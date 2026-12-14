cask "cursorawake" do
  version "0.2.0"
  sha256 "e1fc756031d9043a58e9f8f1059253c6e07af42e81ed46da2c98c40c537ed52b"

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
