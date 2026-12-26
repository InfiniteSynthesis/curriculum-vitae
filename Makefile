BUILD_DIR := build
LATEXMK   := latexmk -pdf -outdir=$(BUILD_DIR)

.PHONY: all watch clean distclean

all: cv.pdf

cv.pdf: cv.tex content/*.tex
	$(LATEXMK) cv.tex
	cp $(BUILD_DIR)/cv.pdf cv.pdf

watch:
	$(LATEXMK) -pvc cv.tex

clean:
	rm -rf $(BUILD_DIR) cv.aux cv.fdb_latexmk cv.fls cv.log cv.out cv.synctex.gz indent.log

distclean: clean
	rm -f cv.pdf
