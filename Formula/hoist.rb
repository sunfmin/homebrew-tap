class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.17"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.17/hoist-0.1.17-macos-universal.tar.gz"
    sha256 "1622e4dba5344a9183dea4b75fa768fa4955ab9741dfed1790f0396176a039eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.17/hoist-0.1.17-linux-arm64.tar.gz"
      sha256 "431a55774bc4fda5f00f3a07df703d01e870b39d16149eb3385bb80bcc7057f0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.17/hoist-0.1.17-linux-x86_64.tar.gz"
      sha256 "0984cac8c00643cb41e73578b4b5c2bc68183279b4265e95b11785b7f15fe15b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
