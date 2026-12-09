class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.71/graduate-0.1.71-macos-universal.tar.gz"
    sha256 "0660041e57869b46b718bc84784fdf3f468ba2723a9fcd640e77b7aeb18c23f0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.71/graduate-0.1.71-linux-arm64.tar.gz"
      sha256 "8f20924ef73312cb96133cbae60758d66fc0e7b67fca367874535c40d042491e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.71/graduate-0.1.71-linux-x86_64.tar.gz"
      sha256 "f3df80db19388fe5827c25a7e324623319c3e114e3def59a51e56f7d9d518f73"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
