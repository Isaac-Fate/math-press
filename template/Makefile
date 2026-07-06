.DEFAULT_GOAL := pdf

TITLE      := $(shell tr -d '\n' < src/title.txt)
PDF        := build/$(TITLE).pdf
MATH_PRESS := $(abspath vendor/math-press)

export TYPST_PACKAGE_PATH := $(MATH_PRESS)/.typst-packages

.PHONY: pdf watch clean setup

setup:
	@test -f $(MATH_PRESS)/typst.toml || \
	  (echo "Run: git submodule update --init --recursive" >&2; exit 1)
	@mkdir -p $(MATH_PRESS)/.typst-packages/local/math-press
	@ln -sfn $(MATH_PRESS) $(MATH_PRESS)/.typst-packages/local/math-press/0.1.0

pdf: setup
	@mkdir -p build
	typst compile --root . src/main.typ "$(PDF)"

watch: setup
	@mkdir -p build
	typst watch --root . src/main.typ "$(PDF)"

clean:
	rm -rf build
