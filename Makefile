run:
	poetry run uvicorn src.main:app --port 8000 --reload

lint:
	poetry run pre-commit run --all-files

env:
	source .venv/bin/activate
