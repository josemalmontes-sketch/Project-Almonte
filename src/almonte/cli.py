"""Minimal Almonte CLI entry point."""

import logging

logger = logging.getLogger(__name__)

def main(argv=None):
    """
    Minimal entry point for Almonte.
    Returns a string so tests can assert behavior.
    """
    logger.info("Almonte CLI started")
    return "almonte:ok"

if __name__ == "__main__":
    print(main())
