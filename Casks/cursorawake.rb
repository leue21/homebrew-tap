cask "cursorawake" do
  version "0.2.3"
  sha256 "8bfc8258b33d06f2a98181a37d76b3029ec71d5d4c475b69282ada29647fe18d"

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
