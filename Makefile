.PHONY: clean clean-test clean-pyc clean-build

PACKAGE = .

# Remove artifacts
clean: clean-pyc clean-test

# Remove Python artifacts
clean-pyc:
	find . -name '*.pyc' -exec rm -f {} +
	find . -name '*.pyo' -exec rm -f {} +
	find . -name '*~' -exec rm -f {} +
	find . -name '__pycache__' -exec rm -fr {} +

# Remove test artifacts
clean-test:
	rm -fr test-reports/
	rm -f .coverage
	rm -fr htmlcov/
	rm -fr .pytest_cache

# Run formatters, checkers and tests
verify: format lint type test

# Format imports and code
format:
	uv run ruff format

# Check lint
lint:
	uv run ruff check --fix

# Check type hint
type:
	uv run pyright

# Run unit tests
test:
	uv run pytest

# Run unit tests with coverage output to terminal
test-cov:
	uv pytest --cov=${PACKAGE} --cov-report=term

# Run unit tests with coverage output to HTML
test-cov-html:
	uv pytest --cov=${PACKAGE} --cov-report=term --cov-report=html

# Clean and install project
install: clean
	uv sync

# Create detect-secrets baseline
secret-baseline:
	uv run detect-secrets scan > .secrets.baseline

# Create .env.example from settings class.
env-example:
	uv run python -m scripts.settings
