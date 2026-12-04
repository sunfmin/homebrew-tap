class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.2"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.2/graduate-0.1.2-macos-universal.tar.gz"
    sha256 "a00f07d93ffaaef13d6fc34e53f07e90b71b455b7aaca32dd3a59e50133e2f42"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.2/graduate-0.1.2-linux-arm64.tar.gz"
      sha256 "f869a40c0108d81411055da7e203853959cc7c98c7704d9a181458beb729ad5b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.2/graduate-0.1.2-linux-x86_64.tar.gz"
      sha256 "50e7e4a6fcebe1c62229c5bf28510733081b3dd846be59dad9ada3cf1b56664c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
