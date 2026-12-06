class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.34/hoist-0.1.34-macos-universal.tar.gz"
    sha256 "b1ca418a650029b8420023ecea307a0ee6bf1bd09a5ebda9bdca2e8bca8df667"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.34/hoist-0.1.34-linux-arm64.tar.gz"
      sha256 "65bfe60b7f55732e324cb3f8dc6f1a7b1fd67838cdc77fc45f587f72bddca8d0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.34/hoist-0.1.34-linux-x86_64.tar.gz"
      sha256 "d5377fefe72e0bafb33185523664936558f9c63abf512626957a77090bcca567"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
