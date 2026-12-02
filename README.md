# Open Textbook Template

A clean, publication-grade LaTeX template for writing a complete STEM textbook—designed so anyone can download the repo, run one command, and start writing immediately.

## Quick Start

### Option 1: Terminal (macOS / Linux)

```sh
make          # builds output/book.pdf (with TOC, bibliography, and index)
make open     # builds and opens output/book.pdf
make watch    # auto-rebuilds whenever you save a .tex file
make clean    # removes build/ and output/
```

*(Requires TeX Live / MacTeX with `xelatex`, `latexmk`, `bibtex`, and `makeindex`.)*

### Option 2: VS Code

1. Open this folder in VS Code with the **LaTeX Workshop** extension installed.
2. Open `book.tex` and press **Save**—`.vscode/settings.json` is already configured.

### Option 3: Overleaf

1. Upload this repository (or connect via GitHub).
2. In Overleaf **Menu → Settings**:
   - Set **Compiler** to **XeLaTeX**.
   - Set **Main document** to `book.tex`.
3. Click **Recompile**.

---

## Repository Layout

```text
Open-Textbook-Template/
├── book.tex                 # Main file — configure parts, chapters, & appendices here
├── references.bib           # BibLaTeX references
├── Makefile                 # One-command builds (make / make open / make watch / make clean)
├── styles/
│   └── textbook.cls         # The entire visual engine in one clean class file
├── frontmatter/
│   ├── titlepage.tex        # Editorial cover + copyright/colophon page
│   ├── preface.tex          # Preface
│   └── notation.tex         # Notation & Symbols table
├── chapters/                # Add one .tex file per chapter
├── appendices/              # Automatically styled as APPENDIX A, B, ...
├── backmatter/
│   └── solutions.tex        # Selected answers to end-of-chapter exercises
└── figures/                 # Drop images (PDF/PNG/JPG) here
```

---

## What's Included Out of the Box

- **Real Book Structure:** 6 selectable theme-synced covers (`swiss-band`, `geometric-field`, `classic-press`, `spine-stripe`, `artwork-frame`, `minimal`), copyright/colophon, preface, quick command reference, automatic table of contents, `\part` dividers, `\chapter`/`\section` hooks (`titlesec`), appendices, selected answers, BibLaTeX bibliography (`references.bib`), and automatic 2-column index (`\index{...}`).
- **Publication Typography:** Unified `STIX Two Text` + `STIX Two Math` + `Helvetica Neue` + `JetBrains Mono` stack with `microtype` and automatic fallbacks (`TeX Gyre Termes/Heros/Cursor`) on Linux/Windows/Overleaf.
- **Screen & Print Modes:** Change `oneside` to `twoside` in `book.tex` for mirrored double-sided print margins.
- **Pedagogical Environments:** `chapteroverview`, `definition`, `theorem`, `lemma`, `proposition`, `corollary`, `proof`, `example` + `\solution`, `takeaway`, `pitfall`, `remark`, and end-of-chapter `exercises` / `exercise` + `\hint`.
- **Tufte-Style Margin Assets:** `\MarginFigure` (shares the `figure` counter—never duplicates numbers), `\MarginNote`, and `\MarginTerm{term}{definition}` (bolds, indexes, and annotates in the margin).
- **Tables, Plots, & Code:** `booktabs` + `siunitx` tables, `pgfplots` `textbookplot` preset, and `listings` syntax-highlighted code blocks.

## Adding a New Chapter

1. Create `chapters/ch03-my-topic.tex` starting with `\chapter{My Topic}`.
2. Add `\input{chapters/ch03-my-topic}` in `book.tex`.
3. Run `make`.
