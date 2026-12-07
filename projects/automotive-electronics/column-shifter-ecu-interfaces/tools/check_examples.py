#!/usr/bin/env python3
"""Static consistency checks for the fictional shifter interface exercise."""
from __future__ import annotations
import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from scripts.decode_shifter_frames import decode_frame  # noqa: E402


def read_csv(path: Path):
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def check_pinout():
    rows = read_csv(ROOT / "data" / "virtual_connector_pinout.csv")
    assert len(rows) == 6
    assert all("禁止接线" in row["scope"] for row in rows)
    assert [r["signal"] for r in rows] == [
        "VBAT_KL30", "IGN_KL15", "GND_KL31", "CAN_H", "CAN_L", "SHIELD"
    ]
    print("PASS: virtual connector pinout contains 6 teaching-only entries")


def check_dbc_and_frames():
    dbc = (ROOT / "examples" / "virtual_shifter.dbc").read_text(encoding="utf-8")
    tokens = [
        "BO_ 801 GearRequest: 8 ShifterECU",
        "SG_ GearReq : 0|3@1+",
        "SG_ GearValid : 3|1@1+",
        "SG_ FaultFlag : 4|1@1+",
        'BA_ "GenMsgCycleTime" BO_ 801 20;',
    ]
    for token in tokens:
        assert token in dbc, f"DBC definition missing: {token}"
    rows = read_csv(ROOT / "data" / "virtual_shifter_frames.csv")
    assert len(rows) == 7
    expected = [
        ("Invalid", 0, 0, "INVALID_SIGNAL"),
        ("P", 1, 0, "VALID"),
        ("R", 1, 0, "VALID"),
        ("N", 1, 0, "VALID"),
        ("D", 1, 0, "VALID"),
        ("D", 1, 1, "FAULT"),
        ("Reserved", 1, 0, "RESERVED_CODE"),
    ]
    for row, exp in zip(rows, expected):
        assert int(row["can_id"], 0) == 0x321
        assert int(row["dlc"]) == 8
        got = decode_frame(row["data_hex"])
        actual = (got["gear_req"], got["gear_valid"],
                  got["fault_flag"], got["decode_status"])
        assert actual == exp, f"frame {row['timestamp_ms']} ms: {actual} != {exp}"
    print("PASS: DBC definition matches the sample CAN frame layout")
    print("PASS: 7 virtual CAN frames decoded consistently")


def check_ports():
    rows = read_csv(ROOT / "data" / "swc_port_mapping.csv")
    pairs = {}
    for row in rows:
        pairs.setdefault(row["interface"], []).append(row)
    for interface, pair in pairs.items():
        assert {r["direction"] for r in pair} == {"Provided", "Required"}, interface
        assert len(pair) == 2, interface
        assert len({r["data_element"] for r in pair}) == 1, interface
        assert len({r["interface_kind"] for r in pair}) == 1, interface
    print("PASS: AUTOSAR PPort/RPort pairs use matching interfaces")


def main():
    check_pinout()
    check_dbc_and_frames()
    check_ports()
    print("LIMIT: these checks do not run CANoe, DaVinci, a real ECU, or a vehicle")


if __name__ == "__main__":
    main()
