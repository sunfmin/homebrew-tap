class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.56/graduate-0.1.56-macos-universal.tar.gz"
    sha256 "df7969591c7c0c3fb982482a2d9ab3e7e8a85b64f1adc6ef34ae99937c084ef6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.56/graduate-0.1.56-linux-arm64.tar.gz"
      sha256 "bdffbe7ce8f42b5bca1a202aa2d3da7e65e5098a24cd3cc8a2b0e345914b4f79"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.56/graduate-0.1.56-linux-x86_64.tar.gz"
      sha256 "334c38fbd9887605a0b6bf9fdbb1efe882c9928efc7803bbe53e01c25b77d16f"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
