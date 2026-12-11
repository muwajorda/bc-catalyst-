# BC Catalyst

Multi-agent breast cancer biomarker hypothesis and evidence orchestration pipeline with strict Pydantic schemas, provenance allowlists, deterministic quote verification, and automated evaluations.

## Architecture
1. **Scope & Symbol Guardrail (`orchestrator.py`)**: Blocks patient-specific dosing/prescription queries and normalizes gene symbols/aliases (`HER2 -> ERBB2`, `ER -> ESR1`, `PR -> PGR`).
2. **Evidence Ingestion & Enrichment (`ingest_civic.py`, `enrich_pubmed.py`)**: Fetches breast cancer biomarker records from the CIViC GraphQL API and batch-enriches PMIDs via NCBI E-utilities into SHA-256-hashed evidence chunks.
3. **Retriever & Provenance Auditor (`retriever.py`)**: Ranks chunks by gene, therapy, and evidence tier (`phase_3_rct` down to `preclinical_in_vitro`), builds a session-scoped `allowed_source_ids` allowlist, and verifies verbatim quote grounding.
4. **Synthesizer (`orchestrator.py`, `llm_synthesizer.py`)**: Generates structured `BiomarkerHypothesis` outputs using either deterministic grounded synthesis or OpenAI/Anthropic structured outputs.

## Quickstart

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"

# 1. Run unit tests
pytest -v

# 2. Ingest CIViC breast cancer records & enrich with PubMed abstracts
python -m bc_catalyst.ingest_civic
python -m bc_catalyst.enrich_pubmed

# 3. Run automated evaluation suite
python -m evals.run_evals --store data/processed/civic_breast_cancer_enriched.jsonl
