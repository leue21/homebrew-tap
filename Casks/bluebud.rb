cask "bluebud" do
  version "0.4.0"
  sha256 "1f3e6296611285aa047387293626d8f6429901dc546b2c9f4235b2105a51fc0a"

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
