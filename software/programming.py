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
import subprocess
import getpass

try:
    import core  # core.py in the same dir
except Exception as e:
    print(f"Error: could not import core.py from the current directory: {e}")
    sys.exit(1)


PACMAN_PKGS = [
    "tmux",
    "uv",
    "ruff",
    "ty",
    "neovim",
    "openscad",
    "ripgrep",
    "markdownlint-cli",
    "nodejs",
    "npm",
    "lazygit",
]

YAY_PKGS = [
    "zen-browser-bin",
]


def _require(attr: str):
    if not hasattr(core, attr):
        print(f"Error: core.py is missing required function: {attr}")
        sys.exit(1)
    return getattr(core, attr)


def setup_docker_arch(install_pacman_packages) -> None:
    """
    Arch Linux Docker setup:
    1. Install docker + docker-compose
    2. Enable & start docker.service
    3. Add current user to docker group (if needed)
    """

    # 1) Install packages
    install_pacman_packages(["docker", "docker-compose", "docker-buildx"])

    # 2) Enable + start docker daemon
    subprocess.run(
        ["sudo", "systemctl", "enable", "--now", "docker"],
        check=True,
    )

    # 3) Ensure user is in docker group
    user = getpass.getuser()

    groups = subprocess.check_output(["groups", user], text=True)
    if "docker" not in groups:
        print(f"Adding {user} to docker group (re-login required)")
        subprocess.run(
            ["sudo", "usermod", "-aG", "docker", user],
            check=True,
        )
    else:
        print(f"{user} already in docker group")


def main() -> int:
    install_pacman_packages = _require("install_pacman_packages")
    install_yay = _require("install_yay")
    install_yay_packages = _require("install_yay_packages")

    install_pacman_packages(PACMAN_PKGS)
    setup_docker_arch(install_pacman_packages)
    install_yay()
    install_yay_packages(YAY_PKGS)

    print("✓ Extras installed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
