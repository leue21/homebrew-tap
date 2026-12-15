cask "cursorawake" do
  version "0.2.1"
  sha256 "db0008179166aa4985778e27f33adb828acb889e6f8c67b40e4970cd36ca1c13"

  url "https://github.com/leue21/cursorawake/releases/download/v#{version}/CursorAwake-#{version}-arm64.zip"
  name "CursorAwake"
  desc "Menu bar sleep prevention and pointer session controls"
  homepage "https://github.com/leue21/cursorawake"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CursorAwake-#{version}-arm64/CursorAwake.app"
  binary "CursorAwake-#{version}-arm64/cursorawake"

  zap trash: [
    "~/.config/cursorawake",
    "~/Library/Preferences/local.cursorawake.app.plist",
  ]
end
