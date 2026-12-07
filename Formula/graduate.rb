class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.44/graduate-0.1.44-macos-universal.tar.gz"
    sha256 "74427dbd1aa18871efee4ed8c5aad1ba9f86003d120461811d4f5aaef6bb4230"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.44/graduate-0.1.44-linux-arm64.tar.gz"
      sha256 "9362ce499441e271ae743f446463181429b8088b6434da8d1c1a2b71ca52632f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.44/graduate-0.1.44-linux-x86_64.tar.gz"
      sha256 "d84a540c3defe4a7525cb0dc2360aa7c5da6a313ebf7698a251e65d4b0e2956c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
