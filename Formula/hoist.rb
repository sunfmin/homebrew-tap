class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.74/hoist-0.1.74-macos-universal.tar.gz"
    sha256 "14832f8f1c2fed4af47caf7b728b0bf13afa41e20448cd699727df0b61e08047"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.74/hoist-0.1.74-linux-arm64.tar.gz"
      sha256 "0ee2da8ed5e6e3049cd54f5546bd1d38852bca4eaa5a3c40342465c1a061fb79"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.74/hoist-0.1.74-linux-x86_64.tar.gz"
      sha256 "307fff31ad7177cc8cc9fba4eabb10e4215116190db0fbc648f367ef5f7d39a9"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
