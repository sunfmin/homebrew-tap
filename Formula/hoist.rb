class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.37/hoist-0.1.37-macos-universal.tar.gz"
    sha256 "e4855f44d1d1fb51fbad28daa7aa3dec4e81345461c310bbb6fbdb1c57cc7faa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.37/hoist-0.1.37-linux-arm64.tar.gz"
      sha256 "d5ced02de1d3a912fd2e8ab4a68cf11e4b509901e88277c638eb8cf6d2498206"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.37/hoist-0.1.37-linux-x86_64.tar.gz"
      sha256 "d3cb0cda9e0af7b60647754cf7a17f887b913fd13853999a6274b58199ef2b96"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
