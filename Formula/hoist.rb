class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.9"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.9/hoist-0.1.9-macos-universal.tar.gz"
    sha256 "52c9d61f933df709437453a02765ca215f542d67c20362e561165d5b16419144"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.9/hoist-0.1.9-linux-arm64.tar.gz"
      sha256 "051e4ffbffe7a7a0f52d52c9ad3143c19fc624afc50acecc20d8d7d5ff1f7264"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.9/hoist-0.1.9-linux-x86_64.tar.gz"
      sha256 "5be61247b714e8bad4aa68fbafe9bcd18ec0c3da73fdb713acb3ccdf96103ac3"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
