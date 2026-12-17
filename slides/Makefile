.DEFAULT_GOAL := render

SLIDES := $(patsubst %.qmd,%.pdf,$(wildcard *.qmd))
COMMON_INPUTS := ../book.bib apa.csl

.PHONY: all render clean

all: render

render: $(SLIDES)

%.pdf: %.qmd $(COMMON_INPUTS)
	quarto render $<

webinar.pdf: webinar.bib line.png line.pdf diff.pdf

clean:
	rm -f $(SLIDES) $(SLIDES:.pdf=.tex) $(SLIDES:.pdf=.log)
