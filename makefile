.PHONY: install dev lint test clean build

install:
	pip install -e .

dev:
	pip install -e ".[dev]"

lint:
	python -m flake8 letx
	python -m mypy letx --explicit-package-bases

test:
	python -m pytest letx/test -v

clean:
	rm -rf build dist *.egg-info __pycache__
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete

build:
	python -m build
