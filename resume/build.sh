#!/usr/bin/env bash
# Builds the resume (English, published at /levi-braga-resume.pdf) and the
# currículo (Portuguese) with TeX Live in Docker, then copies the English PDF
# into public/. Run from anywhere: ./resume/build.sh
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
docker run --rm -v "$PWD":/work -w /work texlive/texlive:latest-medium sh -c '
  tlmgr install preprint marvosym titlesec enumitem babel-portuges babel-english lm >/dev/null 2>&1
  for f in levi-braga-resume levi-braga-curriculo; do
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build "$f.tex" >"build/$f.log" 2>&1 \
      || { echo "pdflatex failed on $f.tex, see resume/build/$f.log"; exit 1; }
  done
  chown -R '"$(id -u):$(id -g)"' build'
cp build/levi-braga-resume.pdf ../public/levi-braga-resume.pdf
echo "built: resume/build/*.pdf, copied the English one to public/"
