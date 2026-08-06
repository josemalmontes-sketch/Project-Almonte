.PHONY: venv install test
venv:
	python -m venv .venv
install:
	.venv/Scripts/activate && pip install -r requirements.txt && pip install -r requirements-dev.txt && pip install -e .
test:
	.venv/Scripts/activate && pytest -q
