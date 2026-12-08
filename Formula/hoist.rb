class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.56/hoist-0.1.56-macos-universal.tar.gz"
    sha256 "e3d42b8a1ea5a5ba41851745e9aa39c1664e4b0e0620c74f71cb07b19daf115b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.56/hoist-0.1.56-linux-arm64.tar.gz"
      sha256 "aea55cec36914ea07d9871f9b99c62a1e502fbc814b21f0e1566a4626379c7dc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.56/hoist-0.1.56-linux-x86_64.tar.gz"
      sha256 "07d12e86b439b8edc70c7d65ec8973d7d7ac181ea8f04a9a1b2c6fd127aa4fc9"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
