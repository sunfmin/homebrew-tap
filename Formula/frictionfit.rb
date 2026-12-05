class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.4"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.4/frictionfit-0.1.4-macos-universal.tar.gz"
    sha256 "7a86ab462de791bbb9e67cf783b851eba1e6bf5cf1ba137344c774fd059c0721"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.4/frictionfit-0.1.4-linux-arm64.tar.gz"
      sha256 "838f81e9b26a274b96493004667592a19949bcccba8ce0a124924b070689feb4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.4/frictionfit-0.1.4-linux-x86_64.tar.gz"
      sha256 "5b751f9d7c1fa9777a7ed27d530e68008b3c425fe16d375aa9a7185a19e2aa19"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
