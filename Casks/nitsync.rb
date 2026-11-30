cask "nitsync" do
  version "1.2.0"
  sha256 "809b3b49bce2dd800809dc1def7758f15be66291d0c37668f4a44079aecbaa4d"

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
