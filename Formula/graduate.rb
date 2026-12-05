class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.24/graduate-0.1.24-macos-universal.tar.gz"
    sha256 "6f2761b8e5628316a59b4772965eff7afaec046b14bf60386d9504d87ff6220a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.24/graduate-0.1.24-linux-arm64.tar.gz"
      sha256 "0ad464372b4c6f0d3e1c8d91d48e9c13fdbfd1e902aa03e7612e655cda1dbce3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.24/graduate-0.1.24-linux-x86_64.tar.gz"
      sha256 "99b4c6eda7da8c43537e4fdd51f5deef068d14a1e23966495861c8342f13e3a5"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
