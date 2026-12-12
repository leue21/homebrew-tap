cask "bluebud" do
  version "0.3.0"
  sha256 "1d3cc9628bb28cd54b610a69d25cd8c2b2eb36de894c82f1d0963a2cb4aca77d"

  url "https://github.com/leue21/bluevia/releases/download/v#{version}/BlueBud-#{version}-aarch64-apple-darwin.zip"
  name "BlueBud"
  desc "Bluetooth headphone battery and noise controls in the menu bar"
  homepage "https://github.com/leue21/bluevia"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "BlueBud.app"

  uninstall quit: "app.bluebud.menubar"

  zap trash: "~/Library/Preferences/app.bluebud.menubar.plist"

  caveats <<~EOS
    BlueBud is ad hoc signed and not notarized. macOS may require first-launch
    approval in System Settings > Privacy & Security. Bluetooth permission may
    need to be granted again after updates.
  EOS
end
