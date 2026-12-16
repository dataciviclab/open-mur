"""Contract test: le chiavi naturali dichiarate nei clean sono univoche.

Skip-based: gira solo se i parquet locali esistono (dopo `make run`).
"""

from __future__ import annotations

from pathlib import Path

import duckdb
import pytest
import yaml

pytestmark = pytest.mark.contract

ROOT = Path(__file__).resolve().parents[1]
CONFIGS = sorted(
    list((ROOT / "datasets").glob("*/dataset.yml"))
    + list((ROOT / "support").glob("*/dataset.yml"))
)


@pytest.mark.parametrize(
    "config_path",
    CONFIGS,
    ids=[str(p.relative_to(ROOT)) for p in CONFIGS],
)
def test_clean_primary_key_unique(config_path: Path) -> None:
    config = yaml.safe_load(config_path.read_text(encoding="utf-8"))
    slug = config["dataset"]["name"]
    files = sorted((ROOT / "out" / "data" / "clean" / slug).glob("*/*_clean.parquet"))
    if not files:
        pytest.skip(f"{slug}: clean non materializzato localmente")

    pk = config["clean"]["validate"]["primary_key"]
    required = config["clean"]["required_columns"]
    con = duckdb.connect()
    try:
        for path in files:
            cols = [r[0] for r in con.execute(
                f"DESCRIBE SELECT * FROM read_parquet('{path}')"
            ).fetchall()]
            assert set(required) <= set(cols), f"{slug}: colonne richieste mancanti in {path.name}"
            key = ", ".join(pk)
            rows, distinct = con.execute(
                f"SELECT count(*), count(DISTINCT ({key})) FROM read_parquet('{path}')"
            ).fetchone()
            assert rows == distinct, f"{slug}/{path.name}: chiave {pk} con duplicati"
    finally:
        con.close()
