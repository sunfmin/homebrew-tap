class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.25/graduate-0.1.25-macos-universal.tar.gz"
    sha256 "19b26ff0297cbd73822b1a620b8dda8d91682290f1e17ab56decf95d889db0de"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.25/graduate-0.1.25-linux-arm64.tar.gz"
      sha256 "d56cd21ad75b98c048acdfe471f536f2868bc335662fc3d60e86453e2f871e5e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.25/graduate-0.1.25-linux-x86_64.tar.gz"
      sha256 "d4b172718cc1c70d47da5348ce4f5c8bafcf0497923b6b93b04d1164bde3ab72"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
