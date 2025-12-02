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
verify: check test

# Run formatters and checkers
check: format lint type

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
	uv run pytest --cov=${PACKAGE} --cov-report=term

# Run unit tests with coverage output to HTML
test-cov-html:
	uv run pytest --cov=${PACKAGE} --cov-report=term --cov-report=html

# Run unit tests with coverage output to XML
test-cov-xml:
	uv run pytest --cov=${PACKAGE} --cov-report=term --cov-report=xml:coverage.xml --junitxml=pytest.xml

# Clean and install project
install: clean
	uv sync --locked --all-extras --dev

# Clean and install project without dev
install-prod: clean
	uv sync --locked --no-dev 

# Create detect-secrets baseline
secret-baseline:
	uv run detect-secrets scan > .secrets.baseline

# Create .env.example from settings class
env-example:
	uv run python -m scripts.settings
