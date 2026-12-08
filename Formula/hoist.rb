class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.55/hoist-0.1.55-macos-universal.tar.gz"
    sha256 "0d7e839a62a7cd5e99fb2354dcf70b291a9416da36b6e4e1481b521c99751bbf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.55/hoist-0.1.55-linux-arm64.tar.gz"
      sha256 "3d240626b91a50cbd49d41d8a09a15b22109f473a9cc2e6ff6bb65701f641501"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.55/hoist-0.1.55-linux-x86_64.tar.gz"
      sha256 "07c6f05710da354eea4ecea773ac15959f3f80099372c740a283dc2b79264cd7"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
