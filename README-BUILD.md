# 编译 IETF 标准草案

## 快速开始

在项目根目录运行：

```bash
./build-draft.sh
```

## 手动编译（如果脚本不工作）

### 1. 进入项目目录

```bash
cd "/Users/lingsitong/Desktop/rpki相关研究/标准/rpki-rp-to-rp"
```

### 2. 生成 XML（Markdown → XML）

```bash
/opt/homebrew/lib/ruby/gems/4.0.0/bin/kramdown-rfc draft-ling-rpki-rp-to-rp.md 2>/dev/null > draft-ling-rpki-rp-to-rp.xml
```

### 3. 生成 TXT（XML → TXT）

```bash
.venv/bin/xml2rfc draft-ling-rpki-rp-to-rp.xml -o draft-ling-rpki-rp-to-rp.txt --text
```

### 4. 生成 HTML（XML → HTML）

```bash
.venv/bin/xml2rfc draft-ling-rpki-rp-to-rp.xml -o draft-ling-rpki-rp-to-rp.html --html
```

## 依赖安装（首次使用）

如果工具未安装，需要先安装：

### 安装 kramdown-rfc（Ruby gem）

```bash
/opt/homebrew/opt/ruby/bin/gem install kramdown-rfc
```

### 安装 xml2rfc（Python package）

```bash
python3 -m venv .venv
.venv/bin/pip install xml2rfc
```

## 生成的文件

- `draft-ling-rpki-rp-to-rp.md` - 源文件（Markdown）
- `draft-ling-rpki-rp-to-rp.xml` - XML 中间格式
- `draft-ling-rpki-rp-to-rp.txt` - IETF 标准文本格式（可提交）
- `draft-ling-rpki-rp-to-rp.html` - HTML 格式（用于预览）

## 注意事项

- 修改 `draft-ling-rpki-rp-to-rp.md` 后，重新运行 `./build-draft.sh` 即可更新所有格式
- 警告信息（如 unused references）不影响生成，可以忽略
- 如果 Ruby 路径不同，修改脚本中的 `KRAMDOWN_RFC` 路径
