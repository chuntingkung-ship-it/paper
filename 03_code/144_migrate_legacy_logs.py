#!/usr/bin/env python3
"""Move explicitly identified legacy logs into the replication environment.

The source list is fixed and narrow. Files are moved, not deleted, and a
manifest records pre/post hashes so the operation is reversible and auditable.
"""
from __future__ import annotations

import hashlib
import json
import shutil
from datetime import datetime, timezone
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]
DEST = PROJECT / "04_outputs" / "00_replication_environment_20260821" / "legacy_root_logs_20260821"
SOURCES = [
    PROJECT / "141_build_case_stylized_facts.log",
    PROJECT / "03_code" / "141_build_case_stylized_facts.log",
    PROJECT / "03_code" / "62_audit_insurer_premium_rate.log",
]
MANIFEST = DEST / "migration_manifest.json"


def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def main() -> int:
    DEST.mkdir(parents=True, exist_ok=True)
    records = []
    for source in SOURCES:
        if source.exists():
            before = digest(source)
            relative = source.relative_to(PROJECT)
            target_name = "__".join(relative.parts)
            target = DEST / target_name
            if target.exists():
                if digest(target) != before:
                    raise RuntimeError(f"destination exists with different hash: {target}")
                source.unlink()
                action = "deduplicated_existing_destination"
            else:
                shutil.move(str(source), str(target))
                action = "moved"
            after = digest(target)
            if before != after:
                raise RuntimeError(f"hash changed during migration: {source}")
            records.append({"source": str(source), "target": str(target), "sha256_before": before, "sha256_after": after, "action": action})
        else:
            relative = source.relative_to(PROJECT)
            target = DEST / "__".join(relative.parts)
            records.append({"source": str(source), "target": str(target), "sha256_before": None, "sha256_after": digest(target) if target.exists() else None, "action": "source_missing_or_previously_migrated"})
    output = {"generated_by": "03_code/144_migrate_legacy_logs.py", "generated_at": datetime.now(timezone.utc).isoformat(), "records": records, "reversible": True}
    MANIFEST.write_text(json.dumps(output, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(output, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
