class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.92/hoist-0.1.92-macos-universal.tar.gz"
    sha256 "30025fac349f9d29e71b69d03e0c78230d0df592cdc3e3e0aec5597f1919785c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.92/hoist-0.1.92-linux-arm64.tar.gz"
      sha256 "4451878535b1ec2ccd31f23d835f7d220583a213caf38767f0aef87411b22feb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.92/hoist-0.1.92-linux-x86_64.tar.gz"
      sha256 "cb94aeda4667250c48476023eeb46ba044aec146dc567bdcccafe190f772241a"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
