import json
from pathlib import Path


REPORT_PATH = Path("/app/report.json")
EXPECTED_REPORT = {
    "total_requests": 6,
    "unique_ips": 3,
    "top_path": "/index.html",
}


def test_report_exists():
    assert REPORT_PATH.exists(), "/app/report.json was not created"


def test_report_is_valid_json_object():
    with REPORT_PATH.open() as f:
        data = json.load(f)
    assert isinstance(data, dict), "report must be a JSON object"


def test_report_contents():
    with REPORT_PATH.open() as f:
        data = json.load(f)
    assert data == EXPECTED_REPORT
