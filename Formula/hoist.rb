class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.36/hoist-0.1.36-macos-universal.tar.gz"
    sha256 "ac0ebd864bb4b656441dab4804a670ac92701312e9e5848b9dd3b46d7bd55b27"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.36/hoist-0.1.36-linux-arm64.tar.gz"
      sha256 "b766927589a1f287c4e294afa78c45074d226ca1f7538ca1b6d3eb68d7f82065"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.36/hoist-0.1.36-linux-x86_64.tar.gz"
      sha256 "77aab2057f0b87082436512e04a4e8952e0d6ae4d7c91ec3eb2875565d75abf3"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
