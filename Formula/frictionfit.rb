class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.43/frictionfit-0.1.43-macos-universal.tar.gz"
    sha256 "b482daf4b2aedb5e453f3ea22117ebf5fc51a2164785dcee948f8504c2cd35be"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.43/frictionfit-0.1.43-linux-arm64.tar.gz"
      sha256 "625048f1f3fcd7d557716d74f42bece108d7299d518d01189208164b74e98a51"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.43/frictionfit-0.1.43-linux-x86_64.tar.gz"
      sha256 "ca9b57e55ad702fcf9eade715fcc643488d8c7f508bce23ed39100d619659615"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
