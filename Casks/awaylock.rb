cask "awaylock" do
  version "0.2.1"
  sha256 "9eb1ad95331140ccf2a4d341bb43dc3520bd04d44cfeb59136bd0d5d513d581e"

  url "https://github.com/hoyangtsai/Awaylock/releases/download/v#{version}/awaylock-#{version}-arm64.zip"
  name "Awaylock"
  desc "Menu bar app that locks your Mac when your phone or watch walks away"
  homepage "https://github.com/hoyangtsai/Awaylock"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Awaylock.app"

  # The app is not notarized by Apple; remove the quarantine flag so it opens directly
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Awaylock.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/app.awaylock.AwayLock",
    "~/Library/Application Support/app.awaylock.awaylock",
    "~/Library/Preferences/com.awaylock.app.plist",
  ]
end
