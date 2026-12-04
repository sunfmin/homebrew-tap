class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.4"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.4/hoist-0.1.4-macos-universal.tar.gz"
    sha256 "44044ec2d8c9ab4a78d91ccd9285e6aed97d19a106a481067a545ea3a1a7008f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.4/hoist-0.1.4-linux-arm64.tar.gz"
      sha256 "fb7b1e8607ddf4ce3b74f256ee2d0d569d41f13779b6570ec6485cb75c5d86b5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.4/hoist-0.1.4-linux-x86_64.tar.gz"
      sha256 "8db3760de8140a21b2e47c3e85827f6f2d39b556a8610daaea39e91a34431def"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
