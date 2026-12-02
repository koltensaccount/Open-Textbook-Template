ROOT := $(CURDIR)
TEXINPUTS := $(ROOT)/styles//:
BUILD := $(ROOT)/build
OUTPUT := $(ROOT)/output
LATEXMK := TEXINPUTS="$(TEXINPUTS)" latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error -outdir=$(BUILD)

.PHONY: all build watch open clean help

all: build

build:
	@mkdir -p $(BUILD) $(OUTPUT)
	$(LATEXMK) book.tex
	cp $(BUILD)/book.pdf $(OUTPUT)/book.pdf
	@echo "Built $(OUTPUT)/book.pdf"

watch:
	@mkdir -p $(BUILD) $(OUTPUT)
	$(LATEXMK) -pvc book.tex

open: build
	open $(OUTPUT)/book.pdf

clean:
	rm -rf $(BUILD) $(OUTPUT)

help:
	@echo "Open Textbook Template — Commands:"
	@echo "  make        Build output/book.pdf (with TOC, bibliography, and index)"
	@echo "  make open   Build and open output/book.pdf"
	@echo "  make watch  Auto-rebuild whenever you save a .tex file"
	@echo "  make clean  Remove build/ and output/"
