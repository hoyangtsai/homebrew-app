cask "setpiece" do
  version "1.1"
  sha256 "05444ef9ba40094fb11276c08202d3b55de6ff1d1bcfacfcb849ae82d54abda6"

  url "https://github.com/hoyangtsai/Setpiece/releases/download/v#{version}/Setpiece-#{version}.zip"
  name "Setpiece"
  desc "Menu bar app that saves and restores window layouts as scenes"
  homepage "https://github.com/hoyangtsai/Setpiece"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Setpiece.app"

  # Quitting first lets Setpiece undo its Caps Lock as Hyper remapping
  uninstall quit: "dev.setpiece.Setpiece"

  zap trash: [
    "~/Library/Application Support/Setpiece",
    "~/Library/Preferences/dev.setpiece.Setpiece.plist",
  ]

  caveats <<~EOS
    Setpiece is not notarized by Apple yet, so macOS blocks it the first time.
    Open it once, then click Open Anyway in System Settings > Privacy & Security,
    or run:
      xattr -dr com.apple.quarantine #{appdir}/Setpiece.app

    Then choose Grant Accessibility Access... in Setpiece's menu bar menu.
  EOS
end
