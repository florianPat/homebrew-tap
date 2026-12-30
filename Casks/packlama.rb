cask "packlama" do
  version "0.6.5"
  sha256 "d7278da50137bd6fbc979bd909e3a1f827e395b8527a2b29129751305085d7bd"

  url "https://github.com/florianPat/colima-ui/releases/download/v#{version}/ColimaUI_#{version}_aarch64.dmg"
  name "Packlama"
  name "ColimaUI"
  desc "Desktop app for Colima with a faster VM stack included"
  homepage "https://github.com/florianPat/colima-ui"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "docker"
  depends_on formula: "docker-buildx"
  depends_on formula: "docker-compose"
  depends_on formula: "docker-credential-helper"
  # colima and limactl in the VM package are built for the macOS of the build machine.
  depends_on macos: :golden_gate

  app "ColimaUI.app"

  # Not notarized: with the mark, macOS blocks the first start. The caveats say so.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ColimaUI.app"]
  end

  uninstall quit: "com.colima.ui"

  # The VM and its data in ~/.krun-lab are not the app's settings and stay.
  zap trash: [
    "~/.colima-ui",
    "~/.gap/run/colima-ui.sock",
    "~/Library/Caches/com.colima.ui",
    "~/Library/Preferences/com.colima.ui.plist",
    "~/Library/Saved Application State/com.colima.ui.savedState",
    "~/Library/WebKit/com.colima.ui",
  ]

  caveats <<~EOS
    The app is not notarized by Apple. This cask removes the quarantine mark, so macOS
    does not check the app at the first start.

    Without administrator rights, install with --appdir=~/Applications. From there ColimaUI
    also updates itself without a password.

    Uninstalling this cask removes only the app. The VM, its containers and volumes stay
    in ~/.krun-lab. To remove them as well, run:
      ~/.krun-lab/uninstall.sh
  EOS
end
