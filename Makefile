PYTHON := .venv/bin/python

.PHONY: black-check \
		black-reformat \
		build \
		build-check \
		check \
		clean \
		isort-check \
		isort-reformat \
		pytest \
		reformat \
		ruff-check \
		ruff-fix \
		setup

# Setup
.venv/.installed: requirements.txt requirements-dev.txt requirements-test.txt
	python3 -m venv .venv
	.venv/bin/pip install --upgrade pip
	.venv/bin/pip install -r requirements.txt
	.venv/bin/pip install -r requirements-dev.txt
	.venv/bin/pip install -r requirements-test.txt
	touch .venv/.installed
setup: .venv/.installed

# Formatting and linting
black-check:
	@$(PYTHON) -m black --check --diff .
black-reformat:
	@$(PYTHON) -m black .
isort-check:
	@$(PYTHON) -m isort --check-only --diff .
isort-reformat:
	@$(PYTHON) -m isort .
ruff-check:
	@$(PYTHON) -m ruff check .
ruff-fix:
	@$(PYTHON) -m ruff check --fix .
check: black-check isort-check ruff-check
reformat: black-reformat isort-reformat ruff-fix

# Unit testing
pytest:
	@$(PYTHON) -m pytest

# Building library
clean:
	find . -type f -name "*.pyc" -not -path "./.venv/*" -delete
	find . -type d -name "__pycache__" -not -path "./.venv/*" -exec rm -rf {} +
	rm -rf *.egg-info .cache build dist
build: clean setup
	@$(PYTHON) -m build
build-check: build
	@$(PYTHON) -m twine check --strict dist/*
