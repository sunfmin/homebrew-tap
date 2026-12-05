class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.23/graduate-0.1.23-macos-universal.tar.gz"
    sha256 "4f729d19fb14b3c8d49cddd5c4798ef34e534a807bb1cc963d83ac08db088166"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.23/graduate-0.1.23-linux-arm64.tar.gz"
      sha256 "9fe1c16d90b62cc9ae6439f04127aa2ce19da476f93babb798a990eb04ad61f5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.23/graduate-0.1.23-linux-x86_64.tar.gz"
      sha256 "3f1ea78567b5eaab1580d3b34789bad0fefee8aa3b34e84e449df1126b4fb3b6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
