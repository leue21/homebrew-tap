class Bluevia < Formula
  desc "Bluetooth device tooling for headphones and earbuds"
  homepage "https://github.com/leue21/bluevia"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.3.0/bluevia-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "6c70dac5b19ab9a5ed4665dfce7308dfbb34bc0bc30110346a82ab78f983e931"
    end
  end

  on_linux do
    depends_on "dbus"
    on_intel do
      url "https://github.com/leue21/bluevia/releases/download/v0.3.0/bluevia-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "011abc3b0cbd99fb2318f2da0d0db8a1c0204085312e519d4c6356c986f54ec4"
    end
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.3.0/bluevia-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22db3aa1a9adeb37d00f78d8e685903c39d2b7b10422c6f08d5b205beaf2423d"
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
