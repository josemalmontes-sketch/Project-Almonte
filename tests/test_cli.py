from almonte.cli import main

def test_cli_returns_ok():
    assert main() == "almonte:ok"
