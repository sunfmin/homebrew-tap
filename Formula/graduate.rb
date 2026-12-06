class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.30/graduate-0.1.30-macos-universal.tar.gz"
    sha256 "90d20a86ea6f88026a1229242e6ba265fcc975ceeff2dbcb2648c30e436852b7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.30/graduate-0.1.30-linux-arm64.tar.gz"
      sha256 "a3ebb7aac57bb4e640580bcf2619bf5c4dad4ffbfa2670698a72c5f24e8e8da8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.30/graduate-0.1.30-linux-x86_64.tar.gz"
      sha256 "9e426117be1fdeebc97bb615fc6189eb7cdb30730b13abdb84c9347dcc4dd519"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
