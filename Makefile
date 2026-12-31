BOOK_DIR := book
BOOK_TARGET ?= hevea
PYTHON ?= python

.PHONY: all build check clean

all: build

build:
	$(MAKE) -C $(BOOK_DIR) $(BOOK_TARGET)

check: build
	@test -s $(BOOK_DIR)/book.tex || (echo "Missing book source $(BOOK_DIR)/book.tex"; exit 1)
	@test -s $(BOOK_DIR)/html/index.html || (echo "Missing built HTML $(BOOK_DIR)/html/index.html"; exit 1)
	$(PYTHON) -m compileall -q thinkstats2 thinkplot
	@echo "ThinkStats2 book check passed."

clean:
	$(MAKE) -C $(BOOK_DIR) clean
	rm -rf $(BOOK_DIR)/html
	find . -type d -name __pycache__ -prune -exec rm -rf {} +
