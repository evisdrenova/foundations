#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "=== Building The AI Canon ==="
echo ""

# Check that papers exist
missing=0
for f in papers/01_alexnet.pdf papers/02_resnet.pdf papers/03_seq2seq.pdf \
         papers/04_attention.pdf papers/05_transformers.pdf papers/06_bert.pdf \
         papers/07_gpt3.pdf papers/08_scaling.pdf papers/09_rlhf.pdf \
         papers/10_diffusion.pdf; do
  if [ ! -f "$f" ]; then
    echo "  MISSING: $f"
    missing=1
  fi
done

if [ "$missing" -eq 1 ]; then
  echo ""
  echo "Some papers are missing. Place all 10 PDFs in papers/ before building."
  exit 1
fi

echo "All papers found."
echo ""

# First pass — generates .aux and .toc
echo "Pass 1/2..."
pdflatex -interaction=nonstopmode -output-directory=output main.tex > /dev/null 2>&1

# Second pass — resolves TOC references
echo "Pass 2/2..."
pdflatex -interaction=nonstopmode -output-directory=output main.tex > /dev/null 2>&1

echo ""
echo "Done! Output: output/main.pdf"
echo "Open with:  open output/main.pdf"
