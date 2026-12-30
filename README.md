# Homebrew tap

    brew install --cask florianpat/tap/packlama

Installs ColimaUI, the desktop app of [Packlama](https://florianpat.github.io/vmm-lab/): Docker on your Mac. Without
administrator rights add `--appdir=~/Applications`.

The app is not notarized by Apple. The cask removes the quarantine mark, so macOS does not check the app at the first
start.

The app updates itself. `brew uninstall --cask packlama` removes only the app; the VM and its data stay in `~/.krun-lab`.
