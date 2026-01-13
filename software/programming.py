#!/usr/bin/env python3
"""
Installs "extras" packages using the shared helpers in core.py (same directory).

Expected core.py interface (same as the core installer script):
- install_pacman_packages(packages: list[str]) -> None
- install_yay() -> None
- install_yay_packages(packages: list[str]) -> None
"""

from __future__ import annotations

import sys

try:
    import core  # core.py in the same dir
except Exception as e:
    print(f"Error: could not import core.py from the current directory: {e}")
    sys.exit(1)


PACMAN_PKGS = [
    "docker",
    "docker-compose",
    "tmux",
    "uv",
    "ruff",
    "ty",
    "neovim",
    "openscad",
    "ripgrep",
    "markdownlint-cli",
    "pyright",
    "nodejs",
    "npm"
]

YAY_PKGS = [
    "zen-browser-bin",
]


def _require(attr: str):
    if not hasattr(core, attr):
        print(f"Error: core.py is missing required function: {attr}")
        sys.exit(1)
    return getattr(core, attr)

def main() -> int:
    install_pacman_packages = _require("install_pacman_packages")
    install_yay = _require("install_yay")
    install_yay_packages = _require("install_yay_packages")

    install_pacman_packages(PACMAN_PKGS)
    install_yay()
    install_yay_packages(YAY_PKGS)

    print("✓ Extras installed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

