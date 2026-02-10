#!/bin/bash
# Build script for IETF draft generation
# Usage: ./build-draft.sh [--pdf]

set -e  # Exit on error

# Change to script directory
cd "$(dirname "$0")"

DRAFT_NAME="draft-ling-sidrops-rov-tag-profile"
MD_FILE="${DRAFT_NAME}.md"
XML_FILE="${DRAFT_NAME}.xml"
TXT_FILE="${DRAFT_NAME}.txt"
HTML_FILE="${DRAFT_NAME}.html"
PDF_FILE="${DRAFT_NAME}.pdf"

# Check for --pdf flag
GENERATE_PDF=false
if [[ "$1" == "--pdf" ]]; then
    GENERATE_PDF=true
fi

# Tool paths
KRAMDOWN_RFC="/opt/homebrew/lib/ruby/gems/4.0.0/bin/kramdown-rfc"
XML2RFC=".venv/bin/xml2rfc"

echo "=== Building IETF Draft: ${DRAFT_NAME} ==="
if [ "$GENERATE_PDF" = true ]; then
    echo "PDF generation: enabled"
fi
echo ""

# Step 1: Generate XML from Markdown
echo "[1/4] Converting Markdown to XML..."
if [ ! -f "$KRAMDOWN_RFC" ]; then
    echo "Error: kramdown-rfc not found at $KRAMDOWN_RFC"
    echo "Please install: /opt/homebrew/opt/ruby/bin/gem install kramdown-rfc"
    exit 1
fi

"$KRAMDOWN_RFC" "$MD_FILE" 2>/dev/null > "$XML_FILE"
if [ $? -eq 0 ]; then
    echo "✓ XML generated: $XML_FILE ($(du -h "$XML_FILE" | cut -f1))"
else
    echo "✗ Failed to generate XML"
    exit 1
fi

# Step 2: Generate TXT from XML
echo "[2/4] Generating TXT format..."
if [ ! -f "$XML2RFC" ]; then
    echo "Error: xml2rfc not found. Creating virtual environment..."
    python3 -m venv .venv
    .venv/bin/pip install xml2rfc
fi

"$XML2RFC" "$XML_FILE" -o "$TXT_FILE" --text 2>&1 | grep -E "(Warning|Error|Created)" || true
if [ -f "$TXT_FILE" ]; then
    echo "✓ TXT generated: $TXT_FILE ($(du -h "$TXT_FILE" | cut -f1))"
else
    echo "✗ Failed to generate TXT"
    exit 1
fi

# Step 3: Generate HTML from XML
echo "[3/4] Generating HTML format..."
"$XML2RFC" "$XML_FILE" -o "$HTML_FILE" --html 2>&1 | grep -E "(Warning|Error|Created)" || true
if [ -f "$HTML_FILE" ]; then
    echo "✓ HTML generated: $HTML_FILE ($(du -h "$HTML_FILE" | cut -f1))"
else
    echo "✗ Failed to generate HTML"
    exit 1
fi

# Step 4: Generate PDF from XML (if requested)
if [ "$GENERATE_PDF" = true ]; then
    echo "[4/4] Generating PDF format..."
    # Check if PDF support is available
    if "$XML2RFC" --help 2>&1 | grep -q "unavailable due to missing external library"; then
        echo "⚠ PDF generation not available. Please install dependencies:"
        echo "  1. Install system libraries: brew install pango gdk-pixbuf libffi"
        echo "  2. Install WeasyPrint: .venv/bin/pip install 'xml2rfc[pdf]'"
        echo "  3. Install fonts: See README-PDF.md for details"
        echo ""
        echo "Skipping PDF generation..."
    else
        "$XML2RFC" "$XML_FILE" -o "$PDF_FILE" --pdf 2>&1 | grep -E "(Warning|Error|Created)" || true
        if [ -f "$PDF_FILE" ]; then
            echo "✓ PDF generated: $PDF_FILE ($(du -h "$PDF_FILE" | cut -f1))"
        else
            echo "✗ Failed to generate PDF"
            echo "  Check README-PDF.md for troubleshooting"
        fi
    fi
else
    echo "[4/4] Skipping PDF generation (use --pdf to enable)"
fi

echo ""
echo "=== Build Complete ==="
echo "Generated files:"
ls -lh "${DRAFT_NAME}".{xml,txt,html} 2>/dev/null | awk '{print "  " $9 " (" $5 ")"}'
if [ -f "$PDF_FILE" ]; then
    ls -lh "$PDF_FILE" | awk '{print "  " $9 " (" $5 ")"}'
fi
