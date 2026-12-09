class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.69/graduate-0.1.69-macos-universal.tar.gz"
    sha256 "73c8f8c9ca7d2686ac8d92e888a63d74327b88714556fc2ae0092cf509557c8e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.69/graduate-0.1.69-linux-arm64.tar.gz"
      sha256 "1fbb8d5fc8488dfc3681176ac02774df18d41347ec070ab34c4c0954fee555fc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.69/graduate-0.1.69-linux-x86_64.tar.gz"
      sha256 "11a75e59b9e5c1e508b50cadb711b4ee0a150c631dbbaf464c994822b2b4cc29"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
