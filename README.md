# Robot Framework API demo

[![Testing passing](https://github.com/guipastl/robot-framework-demo/actions/workflows/robot-api-tests.yml/badge.svg)](https://github.com/guipastl/robot-framework-demo/actions/workflows/robot-api-tests.yml)

This project implements a Robot Framework API test suite against the public Gorest API, following the CRUD-style coverage pattern.

## Included coverage
- Users CRUD checks with validation errors
- Posts list verification
- Todos list verification

## Setup
1. Create and activate a virtual environment
2. Install dependencies
3. Copy .env.example to .env and set your ACCESS_TOKEN

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
copy .env.example .env
```

## Run tests
```bash
robot --outputdir public tests/
```

## CI workflow
A GitHub Actions workflow is included to run the suite automatically on push and pull requests.

The workflow also publishes the generated HTML report at https://guipastl.github.io/robot-framework-demo

---

Developed with 💚 by [Guilherme](https://www.linkedin.com/in/guipastl). 