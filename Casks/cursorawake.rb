cask "cursorawake" do
  version "0.2.2"
  sha256 "5dfae0a9da88258327e1176e8e1aedd2e422f3ce50c0f9e91c0e4550a0fe13bb"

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
