# Default Docker image for LaTeX (can be overridden: make resume IMAGE=my-latex-image)
IMAGE ?= texlive/texlive

resume:
	docker run --rm -v "$$(pwd)":/data -w /data $(IMAGE) pdflatex resume.tex

clean:
	rm -f *.aux *.log *.out *.pdf
