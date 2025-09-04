# Makefile for compiling main.tex using latexmk with xelatex

# Variables
TEX = main.tex
DIST_DIR = dist
AUX_DIR = aux
DATE = $(shell date +%Y-%m-%d)
PWD = $(shell pwd)

GLOBAL_SETTINGS := global_settings.tex
OUTPUT_PDF = $(DIST_DIR)/Large-Scale-Distributed-Marketing-Trends-Engine_Santhosh-Settipalli_2025.pdf

# Run latexmk with xelatex
all: clean $(OUTPUT_PDF) open

$(OUTPUT_PDF): $(TEX)
	# Ensure output directories exist
	$(shell mkdir -p $(DIST_DIR))
	$(shell mkdir -p $(AUX_DIR))

    # --shell-escape - allows xelatex to run external programs from inside the .tex file - need it to convert SVG to PDF
	latexmk -pdflatex='xelatex %O %S' -gg -synctex=1 -time -interaction=nonstopmode --shell-escape -file-line-error -output-directory=$(AUX_DIR) -auxdir=$(AUX_DIR) -pdf -jobname=$(basename $(notdir $@)) $(TEX)
	@mv $(AUX_DIR)/$(notdir $(OUTPUT_PDF)) $(OUTPUT_PDF)

	# Clean auxiliary files after complextion
	# removes aux, log, bbl, etc.

open:
	open $(OUTPUT_PDF)

clean:
	@rm -rf $(DIST_DIR)
	@rm -rf base/$(DIST_DIR)
	@rm -rf $(AUX_DIR)
	@rm -rf base/$(AUX_DIR)

.PHONY: clean all open
