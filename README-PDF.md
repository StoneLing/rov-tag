# 生成 IETF 草案 PDF 版本

## IETF PDF 格式标准

IETF 的 PDF 格式遵循 **RFC 7995: PDF Format for RFCs** 标准，包括：

### 可见要求（Visible Requirements）
- 页面尺寸和边距（A4 或 US Letter）
- 页眉和页脚
- 段落编号
- 分页内容布局质量
- 字体选择（通常使用 Noto 和 Roboto Mono）
- 连字符和换行
- 超链接
- 与其他输出格式的相似性

### 不可见要求（Invisible Requirements）
- 内部文本表示
- Unicode 支持
- 图像处理（artwork）
- 图像文本描述（alt-text）
- 元数据支持
- 文档结构支持
- 嵌入文件
- 数字签名

## 安装 PDF 生成依赖

### 1. 安装系统库（macOS）

```bash
# 使用 Homebrew 安装 Pango 和相关库
brew install pango gdk-pixbuf libffi
```

### 2. 安装 WeasyPrint Python 模块

```bash
cd "/Users/lingsitong/Desktop/rpki相关研究/标准/rpki-rp-to-rp"
.venv/bin/pip install "xml2rfc[pdf]"
```

或者如果使用系统 Python：

```bash
pip install "xml2rfc[pdf]"
```

### 3. 安装 IETF 字体

```bash
# 下载字体
cd /tmp
curl -L https://github.com/ietf-tools/xml2rfc-fonts/releases/latest/download/xml2rfc-fonts.tar.gz -o xml2rfc-fonts.tar.gz
tar -xzf xml2rfc-fonts.tar.gz

# macOS 安装字体（需要管理员权限）
# 方法 1: 手动复制到系统字体目录
sudo cp -r xml2rfc-fonts/noto/* /Library/Fonts/
sudo cp -r xml2rfc-fonts/roboto_mono/* /Library/Fonts/

# 方法 2: 使用 Font Book（图形界面）
# 打开 Font Book，然后拖拽字体文件夹到 Font Book 中
```

## 生成 PDF

### 方法 1: 使用更新后的编译脚本

```bash
cd "/Users/lingsitong/Desktop/rpki相关研究/标准/rpki-rp-to-rp"
./build-draft.sh --pdf
```

### 方法 2: 手动生成

```bash
cd "/Users/lingsitong/Desktop/rpki相关研究/标准/rpki-rp-to-rp"

# 1. 生成 XML（如果还没有）
/opt/homebrew/lib/ruby/gems/4.0.0/bin/kramdown-rfc draft-ling-rpki-rp-to-rp.md 2>/dev/null > draft-ling-rpki-rp-to-rp.xml

# 2. 生成 PDF
.venv/bin/xml2rfc draft-ling-rpki-rp-to-rp.xml -o draft-ling-rpki-rp-to-rp.pdf --pdf
```

## 验证 PDF 生成是否可用

```bash
cd "/Users/lingsitong/Desktop/rpki相关研究/标准/rpki-rp-to-rp"
.venv/bin/xml2rfc --help | grep -i pdf
```

如果看到 `--pdf` 选项（而不是 "unavailable"），说明 PDF 功能已启用。

## 替代方案：从 HTML 生成 PDF

如果 WeasyPrint 安装遇到问题，可以使用其他工具从 HTML 生成 PDF：

### 使用 wkhtmltopdf

```bash
# 安装
brew install wkhtmltopdf

# 生成 PDF
wkhtmltopdf draft-ling-rpki-rp-to-rp.html draft-ling-rpki-rp-to-rp.pdf
```

### 使用浏览器打印功能

1. 在浏览器中打开 `draft-ling-rpki-rp-to-rp.html`
2. 使用浏览器的"打印"功能（Cmd+P）
3. 选择"另存为 PDF"
4. 调整页面设置以符合 RFC 7995 要求（A4 或 US Letter）

**注意**：这种方法生成的 PDF 可能不完全符合 RFC 7995 标准，但适合快速预览。

## IETF 官方 PDF 生成

IETF 官方在发布 RFC 时会自动生成符合 RFC 7995 的 PDF 版本。对于 Internet-Draft，通常：

- **提交时**：只需要 TXT 格式
- **发布后**：IETF 会自动生成 HTML 和 PDF 版本

如果您需要符合标准的 PDF 用于内部审查或演示，建议使用 xml2rfc 的 `--pdf` 选项。

## 故障排除

### 问题：`--pdf` 选项不可用

**解决方案**：
1. 确认已安装系统库：`brew list pango`
2. 确认已安装 WeasyPrint：`.venv/bin/pip list | grep -i weasy`
3. 确认字体已安装：检查 `/Library/Fonts/` 中是否有 Noto 和 Roboto Mono 字体

### 问题：PDF 生成失败，提示字体缺失

**解决方案**：
1. 重新安装字体（见上方步骤 3）
2. 刷新字体缓存：`sudo atsutil databases -remove`

### 问题：WeasyPrint 安装失败

**解决方案**：
- 确保已安装所有系统依赖：`brew install pango gdk-pixbuf libffi cairo`
- 查看 WeasyPrint 文档：https://doc.courtbouillon.org/weasyprint/stable/first_steps.html
