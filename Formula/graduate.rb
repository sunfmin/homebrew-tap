class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo is being taken to production: pin it, list what it does with evidence, account for each item in the product.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.124"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.124/graduate-0.1.124-macos-universal.tar.gz"
    sha256 "5894268b724c99745a41a041e9c2a5ca185768b4eb54ed12418f9ee8a01d607c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/graduate/releases/download/v0.1.124/graduate-0.1.124-linux-arm64.tar.gz"
      sha256 "723cdc5c8c0f6224dde2349e8dbeb6c5801a8d0d46b7efdf1f4085125deffccb"
    end
    on_intel do
      url "https://github.com/sunfmin/graduate/releases/download/v0.1.124/graduate-0.1.124-linux-x86_64.tar.gz"
      sha256 "218af0e2d71c88270e6dbd74d0bb53b83eba8de4acce4fb13dc374fe0c989962"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
