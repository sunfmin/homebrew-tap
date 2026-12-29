class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo is being taken to production: pin it, list what it does with evidence, account for each item in the product.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.123"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.123/graduate-0.1.123-macos-universal.tar.gz"
    sha256 "9631f5eadfa424bfa8ebda926be973fa6a87f4094dd8277c9c88ca026819bfe6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/graduate/releases/download/v0.1.123/graduate-0.1.123-linux-arm64.tar.gz"
      sha256 "861c7cba5d06747bb48cf320b2a39dcc3f53f247bdb2fc0ed5e8d2a93dcd0004"
    end
    on_intel do
      url "https://github.com/sunfmin/graduate/releases/download/v0.1.123/graduate-0.1.123-linux-x86_64.tar.gz"
      sha256 "174282bd73ea889802003cedb5ef2518dd5b53590264bf660212cc0c2afbaeb9"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
