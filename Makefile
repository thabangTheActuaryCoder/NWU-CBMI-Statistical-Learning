# Build all NWU CBMI Statistical Learning Beamer slide decks
PDFLATEX := pdflatex -interaction=nonstopmode -halt-on-error
SLIDE_DIR := slides
PDF_DIR := pdf
TEX_FILES := $(wildcard $(SLIDE_DIR)/L*.tex)
PDF_FILES := $(patsubst $(SLIDE_DIR)/%.tex,$(PDF_DIR)/%.pdf,$(TEX_FILES))

.PHONY: all clean

all: $(PDF_FILES)

$(PDF_DIR)/%.pdf: $(SLIDE_DIR)/%.tex style/nwu-cbmi-beamer.sty
	@mkdir -p $(PDF_DIR)
	cd $(SLIDE_DIR) && TEXINPUTS="../style//:" $(PDFLATEX) $(notdir $<) >/dev/null
	cd $(SLIDE_DIR) && TEXINPUTS="../style//:" $(PDFLATEX) $(notdir $<) >/dev/null
	mv $(SLIDE_DIR)/$*.pdf $@
	rm -f $(SLIDE_DIR)/$*.aux $(SLIDE_DIR)/$*.log $(SLIDE_DIR)/$*.nav $(SLIDE_DIR)/$*.out $(SLIDE_DIR)/$*.snm $(SLIDE_DIR)/$*.toc $(SLIDE_DIR)/$*.vrb

clean:
	rm -f $(SLIDE_DIR)/*.aux $(SLIDE_DIR)/*.log $(SLIDE_DIR)/*.nav $(SLIDE_DIR)/*.out $(SLIDE_DIR)/*.snm $(SLIDE_DIR)/*.toc $(SLIDE_DIR)/*.vrb $(PDF_DIR)/*.pdf
