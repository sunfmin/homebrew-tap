class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.65/hoist-0.1.65-macos-universal.tar.gz"
    sha256 "a289213a120ab25f4fc6396f00a6eac5281c582d9ed202b265f04e119984eca2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.65/hoist-0.1.65-linux-arm64.tar.gz"
      sha256 "c2fad154b3b5e0d2cbce3547131f297590358515096c0b4000eb947b41f88dc9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.65/hoist-0.1.65-linux-x86_64.tar.gz"
      sha256 "397e5a9ced937d082b8fbf5509a48de1d0f4d1bac05b5c3aa68854f2799972fa"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
