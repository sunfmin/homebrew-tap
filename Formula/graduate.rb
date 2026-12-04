class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.7"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.7/graduate-0.1.7-macos-universal.tar.gz"
    sha256 "3e251742a3d9e66e62b08542d3d3d817ae843abb53aa46b0bc95519e248db646"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.7/graduate-0.1.7-linux-arm64.tar.gz"
      sha256 "886e6e332c81103c5a0ca751226460ee4fc9a020632e2aaf7970ac8e789e5e47"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.7/graduate-0.1.7-linux-x86_64.tar.gz"
      sha256 "4cb94018c52a00f42e0a358169e1702ae6390f1b082013722e6e9a48063b7036"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
