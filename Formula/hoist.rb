class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.79/hoist-0.1.79-macos-universal.tar.gz"
    sha256 "fffaa2613fa4b59bdd67a05054d80d0925cc65d430d412434085fbd34e7307a5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.79/hoist-0.1.79-linux-arm64.tar.gz"
      sha256 "94fe6390cd947725a585882437c746afa03922c8d24887f155c87cf49f0e310f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.79/hoist-0.1.79-linux-x86_64.tar.gz"
      sha256 "aca726fc1fb8c1c7b792e67acdd12a3cb833e3f971a833d460b8cf617df9cc11"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
