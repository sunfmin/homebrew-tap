class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.82/graduate-0.1.82-macos-universal.tar.gz"
    sha256 "137bda318244ca699b5267d62cd22fc7d393c37396ce243970b2cd78d9ae672b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.82/graduate-0.1.82-linux-arm64.tar.gz"
      sha256 "19d200762969c0eb740f5b83d92e31b23c5b29656e580c07078ef71f03d4d2e4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.82/graduate-0.1.82-linux-x86_64.tar.gz"
      sha256 "6e8ec63e5753d4c19c5d18ce63f7551064c7f1d2277745c1b4d197a05ad63723"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
