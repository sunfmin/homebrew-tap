class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.4"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.4/graduate-0.1.4-macos-universal.tar.gz"
    sha256 "f1ec0465d4e7db5edd07d2807d3c930f66b951669d07ae91a42998c536697400"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.4/graduate-0.1.4-linux-arm64.tar.gz"
      sha256 "c7d24f7d4319304e4bc361ba44c702bd49ab4bda6b8d1f0cc523cf73b626a984"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.4/graduate-0.1.4-linux-x86_64.tar.gz"
      sha256 "dd3f4f60974f42d706bafc75c07f0c6f0458220304ac8135a24b93c308b63696"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
