class Bluevia < Formula
  desc "Bluetooth device tooling for headphones and earbuds"
  homepage "https://github.com/leue21/bluevia"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.4.0/bluevia-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c40c69e6b11398484a4b6a30fc750fc085df48f3137c2ecbba7525f663c8f3f"
    end
  end

  on_linux do
    depends_on "dbus"
    on_intel do
      url "https://github.com/leue21/bluevia/releases/download/v0.4.0/bluevia-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "878b9f73c36b69e114e004c077b7092641e9a0fca5c1cde33eb603cb4da76223"
    end
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.4.0/bluevia-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b206d9a045ece56ccc6bba90354226e622f8df44e1c9d68d918be88ef529ac7"
    end
  end

  def install
    bin.install "bluevia"
    pkgshare.install "THIRD_PARTY_LICENSES.txt"
  end

  def caveats
    on_linux do
      "Requires BlueZ and the system libdbus-1.so.3 (Debian/Ubuntu: libdbus-1-3)."
    end
  end

  test do
    assert_match "mock", shell_output("#{bin}/bluevia --mock scan")
  end
end
