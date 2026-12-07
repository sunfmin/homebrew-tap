class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.44/hoist-0.1.44-macos-universal.tar.gz"
    sha256 "b12070e169cc44933010622cc118544b4fc42451474e5186ab8c75c890c90a85"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.44/hoist-0.1.44-linux-arm64.tar.gz"
      sha256 "fb95fc979154c564780086eb64655d5c72676f8f7df6492d2da48b13d83dd5de"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.44/hoist-0.1.44-linux-x86_64.tar.gz"
      sha256 "569f436f3e573a055adf29fb6ee6a82a90cd3079248ba7e2175b104cc38d0199"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
