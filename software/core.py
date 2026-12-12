#!/usr/bin/env python3
import subprocess
import shutil
import sys
from pathlib import Path

PACMAN_PKGS = [
    "base-devel",
    "hyprland",
    "hyprlauncher",
    "hyprpolkitagent",
    "hyprpaper",
    "hypridle",
    "hyprlock",
    "xdg-desktop-portal-hyprland",
    "wireplumber",
    "pipewire",
    "qt5-wayland",
    "qt6-wayland",
    "noto-fonts",
    "noto-fonts-emoji",
    "waybar",
    "yazi",
    "ghostty",
    "wl-clip-persist",
    "zip",
    "unzip",
    "mako",
    "hyprshot",
    "brightnessctl",
    "network-manager-applet",
    "playerctl",
    "dolphin",
    "power-profiles-daemon",
    "ttf-jetbrains-mono",
    "ttf-jetbrains-mono-nerd",
    "ttf-font-awesome",
    "ttf-roboto",
]

YAY_PKGS = [
    "hyprshutdown-git",
    "getnf",
    "overskride",
]


def run(cmd, check=True):
    print(f"→ {' '.join(cmd)}")
    return subprocess.run(cmd, check=check)


def is_pacman_installed(pkg):
    return (
        subprocess.run(
            ["pacman", "-Qi", pkg],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        ).returncode
        == 0
    )


def install_pacman_packages(packages):
    to_install = [pkg for pkg in packages if not is_pacman_installed(pkg)]

    if not to_install:
        print("✓ All pacman packages are already installed")
        return

    print("Installing pacman packages:")
    for pkg in to_install:
        print(f"  - {pkg}")

    run(["sudo", "pacman", "-S", "--needed"] + to_install)


def is_yay_installed():
    return shutil.which("yay") is not None


def install_yay():
    if is_yay_installed():
        print("✓ yay is already installed")
        return

    print("Installing yay from AUR")
    tmp_dir = Path("/tmp/yay")

    if tmp_dir.exists():
        run(["rm", "-rf", str(tmp_dir)])

    run(["git", "clone", "https://aur.archlinux.org/yay.git", str(tmp_dir)])
    run(["bash", "-c", f"cd {tmp_dir} && makepkg -si"], check=True)


def is_yay_pkg_installed(pkg):
    return (
        subprocess.run(
            ["yay", "-Qi", pkg],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        ).returncode
        == 0
    )


def install_yay_packages(packages):
    to_install = [pkg for pkg in packages if not is_yay_pkg_installed(pkg)]

    if not to_install:
        print("✓ All AUR packages are already installed")
        return

    print("Installing AUR packages:")
    for pkg in to_install:
        print(f"  - {pkg}")

    run(["yay", "-S", "--needed"] + to_install)


def main():
    if shutil.which("pacman") is None:
        print("Error: pacman not found. This script is for Arch Linux.")
        sys.exit(1)

    install_pacman_packages(PACMAN_PKGS)
    install_yay()
    install_yay_packages(YAY_PKGS)

    print("✓ All done")


if __name__ == "__main__":
    main()
