class Bluevia < Formula
  desc "Bluetooth device tooling for headphones and earbuds"
  homepage "https://github.com/leue21/bluevia"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.2.0/bluevia-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6638bb8cf86914cb3f940c5d8db981e2854ca4d0325d7d6b3333a5129d9eed59"
    end
  end

  on_linux do
    depends_on "dbus"
    on_intel do
      url "https://github.com/leue21/bluevia/releases/download/v0.2.0/bluevia-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8fbce9ea75fb90ef6206ac6049cdcdbbc79f432506c6e0cc7315e30d77a4d14"
    end
    on_arm do
      url "https://github.com/leue21/bluevia/releases/download/v0.2.0/bluevia-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "779862116c65460d419787af8a7d754bea45707dccdcb8ebba98bca0f8fc2e29"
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
