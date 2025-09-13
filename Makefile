# LaTeX Makefile
TEX_FILE = main.tex
PDF_FILE = main.pdf

# Track included sources and assets so make rebuilds when they change
TEX_DIR := tex
TEX_SOURCES := $(wildcard $(TEX_DIR)/*.tex)
IMAGES := $(wildcard $(TEX_DIR)/*.png) $(wildcard $(TEX_DIR)/*.jpg) $(wildcard $(TEX_DIR)/*.jpeg) $(wildcard $(TEX_DIR)/*.pdf) $(wildcard $(TEX_DIR)/*.eps)

AUX_FILES = *.aux *.log *.out *.toc *.fdb_latexmk *.fls *.synctex.gz

# Default target
all: $(PDF_FILE)

# Compile PDF from LaTeX (XeLaTeX for TTF/OTF fonts)
$(PDF_FILE): $(TEX_FILE) $(TEX_SOURCES) $(IMAGES)
	xelatex $(TEX_FILE)
	xelatex $(TEX_FILE)

# Clean auxiliary files
clean:
	rm -f $(AUX_FILES)

# Clean everything including PDF
clean-all: clean
	rm -f $(PDF_FILE)

# Force rebuild
rebuild: clean-all all

# Open PDF (macOS)
open: $(PDF_FILE)
	open $(PDF_FILE)

# Help
help:
	@echo "Available targets:"
	@echo "  all       - Build PDF (default)"
	@echo "  clean     - Remove auxiliary files"
	@echo "  clean-all - Remove all generated files"
	@echo "  rebuild   - Clean and rebuild"
	@echo "  open      - Open PDF in default viewer"
	@echo "  help      - Show this help"

.PHONY: all clean clean-all rebuild open help
