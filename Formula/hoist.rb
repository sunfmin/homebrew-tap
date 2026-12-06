class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.26/hoist-0.1.26-macos-universal.tar.gz"
    sha256 "e19522544f58d435bf5289fec44339e22749842ec280003e9f48fa2cd5bb8bcc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.26/hoist-0.1.26-linux-arm64.tar.gz"
      sha256 "1c7ff8f406689a514f7fb396f36dc215fcfe436a1b52991a823c01282482fa90"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.26/hoist-0.1.26-linux-x86_64.tar.gz"
      sha256 "76878e96e94317bdde268e0995d11faca30f9d8c46767687b1af9cbcca067df3"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
