class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.53/frictionfit-0.1.53-macos-universal.tar.gz"
    sha256 "87c8f0b4e6e4b6f5ae46fb18fa2991fdf28f9b3450bfeb484f7e7df4efb52e6c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.53/frictionfit-0.1.53-linux-arm64.tar.gz"
      sha256 "7e6c9fe548678d402147df8378201aa3b35739fd6f40d1a0aae5f6e1cc2e9d08"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.53/frictionfit-0.1.53-linux-x86_64.tar.gz"
      sha256 "340824d6ad57b17cea9408248b593885500625537c5327c7c5c7efe34b38e906"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
