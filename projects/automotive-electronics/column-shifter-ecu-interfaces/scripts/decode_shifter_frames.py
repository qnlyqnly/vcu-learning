#!/usr/bin/env python3
"""Decode the repository's fictional 0x321 shifter teaching frames.

Uses only the Python standard library. This is not a production CAN decoder
and does not decode arbitrary DBC files.
"""
from __future__ import annotations
import argparse
import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_INPUT = ROOT / "data" / "virtual_shifter_frames.csv"
DEFAULT_OUTPUT = ROOT / "outputs" / "decoded_frames.csv"
GEAR_LABELS = {0: "Invalid", 1: "P", 2: "R", 3: "N", 4: "D",
               5: "Reserved", 6: "Reserved", 7: "Reserved"}


def decode_frame(data_hex: str) -> dict[str, str | int]:
    parts = data_hex.split()
    if len(parts) != 8:
        raise ValueError(f"expected 8 data bytes, got {len(parts)}")
    payload = [int(part, 16) for part in parts]
    byte0 = payload[0]
    gear_raw = byte0 & 0b00000111
    gear_valid = (byte0 >> 3) & 1
    fault_flag = (byte0 >> 4) & 1
    if not gear_valid:
        status = "INVALID_SIGNAL"
    elif fault_flag:
        status = "FAULT"
    elif gear_raw <= 4:
        status = "VALID"
    else:
        status = "RESERVED_CODE"
    return {
        "gear_req_raw": gear_raw,
        "gear_req": GEAR_LABELS[gear_raw],
        "gear_valid": gear_valid,
        "fault_flag": fault_flag,
        "decode_status": status,
    }


def run(input_path: Path, output_path: Path) -> int:
    output_path.parent.mkdir(parents=True, exist_ok=True)
    rows_out = []
    with input_path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        required = {"timestamp_ms", "can_id", "dlc", "data_hex", "scenario"}
        if not required.issubset(reader.fieldnames or []):
            raise ValueError(f"input CSV must contain columns: {sorted(required)}")
        for row in reader:
            can_id = int(row["can_id"], 0)
            dlc = int(row["dlc"])
            if can_id != 0x321:
                raise ValueError(f"unexpected teaching CAN ID: {row['can_id']}")
            if dlc != 8:
                raise ValueError(f"expected DLC 8, got {dlc}")
            rows_out.append({
                "timestamp_ms": row["timestamp_ms"],
                "can_id": f"0x{can_id:03X}",
                "dlc": dlc,
                **decode_frame(row["data_hex"]),
                "scenario": row["scenario"],
            })
    fields = ["timestamp_ms", "can_id", "dlc", "gear_req_raw", "gear_req",
              "gear_valid", "fault_flag", "decode_status", "scenario"]
    with output_path.open("w", encoding="utf-8-sig", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows_out)
    print(f"Decoded {len(rows_out)} fictional teaching frames.")
    print(f"Output: {output_path}")
    return len(rows_out)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    args = parser.parse_args()
    run(args.input, args.output)


if __name__ == "__main__":
    main()
