class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.36/graduate-0.1.36-macos-universal.tar.gz"
    sha256 "91ae3726bd9a5c26aa9bd76356eaa885e358daa1e291d22c7b412bd596a1a55f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.36/graduate-0.1.36-linux-arm64.tar.gz"
      sha256 "e521ae4113cc3d093fa8e8f5d0b2de2f3452208358ce976a53b642a419ef30d7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.36/graduate-0.1.36-linux-x86_64.tar.gz"
      sha256 "659409018c8a7b0b8287401b53843e3a0cca58a042ceb88bfe274bf9fafe329d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
