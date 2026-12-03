# Компиляция всех asy файлов
# Все asy файлы в директории
ASYs = $(wildcard *.asy)
# Нужно произвести pdf файлы с теми же именами
PDFs = $(ASYs:.asy=.pdf)

all: $(PDFs)

%.pdf: %.asy
	@echo Компилируется файл: $<
	-@asy -noV -v -f pdf $<

.PHONY: clean cleanall
clean:
	-rm -fv *.tex *.ps *.aux *.log

clean_output:
	-rm -fv *.pdf
	-rm -fv *.html
	-rm -fv *.png
	-rm -fv *.svg