This starter implements a deterministic **Cross Border Compliance (CBC)** checker based on internal GEMCOMM/CBC guidance.

## Run

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt

python src/cbc_checker.py --input examples/sample_input.json
```

Outputs a JSON report into `logs/`.

## Input

See `schemas/input.schema.json` and `examples/sample_input.json`.

## Rules

Rules are in `policies/cbc_rules.yaml`.
