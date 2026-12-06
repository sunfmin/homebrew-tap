class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.35/hoist-0.1.35-macos-universal.tar.gz"
    sha256 "8c9631960c0292d82a6e24cf0d08599942f43dd02b95d13080181dd108cb003f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.35/hoist-0.1.35-linux-arm64.tar.gz"
      sha256 "2847b891dec7a9f6419407a38d19c5c76c18bd08efad80807702bd444b70f36c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.35/hoist-0.1.35-linux-x86_64.tar.gz"
      sha256 "aab833efe0044ca0bd88fe54a1b1480d6c3a58691fdb7214a70c7f3a8178dbca"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
