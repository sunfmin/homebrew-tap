class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.47/hoist-0.1.47-macos-universal.tar.gz"
    sha256 "35fc6758638ce1b7f002a8bdb3f5abb5a2651232285e2dd41add4a8996dfa7a0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.47/hoist-0.1.47-linux-arm64.tar.gz"
      sha256 "b9dc8f6416e54b0ed2db1a8ce2c26fce8de6433831bd2b7a93ebc2a4bb4601c0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.47/hoist-0.1.47-linux-x86_64.tar.gz"
      sha256 "f4d6abeca5133bb7214b8fda004d47a67f3a3064eefab5f58c45c3df5bd3b06c"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
