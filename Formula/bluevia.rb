class Bluevia < Formula
  desc "Bluetooth device tooling for headphones and earbuds"
  homepage "https://github.com/leue21/bluevia"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.1.0/bluevia-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a30ceebba60dfef649cf8db3f3e74b4d3e6f4e1e3b54b7b3da1920607feb818b"
    end
  end

  on_linux do
    depends_on "dbus"
    on_intel do
      url "https://github.com/leue21/bluevia/releases/download/v0.1.0/bluevia-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f1212b0fd2767e4da45c7013b22f763c455a74ee45457795f00bbafd01ca43d"
    end
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.1.0/bluevia-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5954f51b193ba38e8775c0ddfa76f6192882b24b0f107b0cf0539fb338f2c3b2"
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
