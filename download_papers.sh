#!/bin/bash
set -e

cd "$(dirname "$0")"
mkdir -p papers

echo "=== Downloading AI Canon papers ==="
echo ""

download() {
  local filename="$1"
  local url="$2"
  if [ -f "papers/$filename" ]; then
    echo "  EXISTS: $filename"
  else
    echo "  Downloading $filename..."
    curl -sL -o "papers/$filename" "$url"
    if [ -f "papers/$filename" ] && [ -s "papers/$filename" ]; then
      echo "    OK"
    else
      echo "    FAILED — download manually from: $url"
      rm -f "papers/$filename"
    fi
  fi
}

download "01_alexnet.pdf" "https://papers.nips.cc/paper/2012/file/c399862d3b9d6b76c8436e924a68c45b-Paper.pdf"
download "02_resnet.pdf"  "https://arxiv.org/pdf/1512.03385"
download "03_seq2seq.pdf" "https://arxiv.org/pdf/1409.3215"
download "04_attention.pdf" "https://arxiv.org/pdf/1409.0473"
download "05_transformers.pdf" "https://arxiv.org/pdf/1706.03762"
download "06_bert.pdf"    "https://arxiv.org/pdf/1810.04805"
download "07_gpt3.pdf"    "https://arxiv.org/pdf/2005.14165"
download "08_scaling.pdf" "https://arxiv.org/pdf/2001.08361"
download "09_rlhf.pdf"    "https://arxiv.org/pdf/2203.02155"
download "10_diffusion.pdf" "https://arxiv.org/pdf/2006.11239"

echo ""
echo "Done. Check papers/ directory."
