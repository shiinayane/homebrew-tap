cask "nitsync" do
  version "1.2.1"
  sha256 "cd2a1eacf4e5bc6a7bc33c2e22cc0d297e886c374da0406cb397f259f5adb258"

  url "https://github.com/shiinayane/NitSync/releases/download/v#{version}/NitSync-#{version}.zip"
  name "NitSync"
  desc "Match an external monitor's brightness to the built-in display in nits"
  homepage "https://github.com/shiinayane/NitSync"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NitSync.app"

  uninstall quit: "local.nitsync"

  zap trash: "~/Library/Preferences/local.nitsync.plist"

  caveats <<~EOS
    If you used color calibration, put the original color profiles back
    before uninstalling, with the calibrated displays connected:
      open -a NitSync --args --reset-color
  EOS
end
