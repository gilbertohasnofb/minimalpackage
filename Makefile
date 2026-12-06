PYTHON := .venv/bin/python

.PHONY: build black-check black-reformat clean checks isort-check isort-reformat reformat \
	ruff-check ruff-fix setup pytest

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
ruff-check:
	@$(PYTHON) -m ruff check .
ruff-fix:
	@$(PYTHON) -m ruff check --fix .
checks: black-check  isort-check ruff-check
reformat: black-reformat isort-reformat ruff-fix

# Unit testing
pytest:
	@$(PYTHON) -m pytest

# Building library
clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
	rm -Rif *.egg-info/
	rm -Rif .cache
	rm -Rif build
	rm -Rif dist
build: setup
	@$(PYTHON) -m build