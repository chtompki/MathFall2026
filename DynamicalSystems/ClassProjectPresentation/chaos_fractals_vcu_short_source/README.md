# Chaos and Fractals: ten-minute Beamer presentation

10 main slides (10 minutes total), followed by 4 backup slides.

## Build
Run from this directory:

    pdflatex chaos_fractals_vcu.tex
    pdflatex chaos_fractals_vcu.tex
    pdflatex speaker_notes.tex

Requires a standard TeX Live/MiKTeX installation with Beamer, TikZ, lmodern, and booktabs. All plot assets are included. Speaker notes are also embedded in the Beamer source using talknote commands; the supplied PDF hides them.

## Template provenance
Adapted from the publicly available VCU/VIPBG community template:
https://github.com/lf-araujo/vcu-rmarkdown-beamer-template

The upstream Pandoc/R Markdown template defines VCU yellow FDBD10, black and white backgrounds, gold title text, and no navigation symbols. This deck converts that styling to ordinary standalone Beamer. Its image backgrounds could not be downloaded, so the backgrounds are recreated in editable LaTeX without a university seal. It is not represented as a verified official university-wide template.

## Source material
Based on classProjectPart2.pdf (November 13, 2026), checked against its LaTeX source, Python code, MATLAB script, and supplied figures. Figures are copied unchanged from the project. Original files were not modified.

The dimension backup slide clarifies a discrepancy in the report: the supplied MATLAB code uses log(1/r), so the slope estimates +d; a fit against log(r) estimates -d. Bak's approximately 0.87 result is attributed to Bak, not claimed as a validation from the project's finite grid.
