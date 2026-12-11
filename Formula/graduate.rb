class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.81/graduate-0.1.81-macos-universal.tar.gz"
    sha256 "672ac7aa619423408c95b12be27b9c032ab3835c61dffaf079099e69d70e39ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.81/graduate-0.1.81-linux-arm64.tar.gz"
      sha256 "0ff9493bc0ee109982fcdd3793aa70a04f74fbb8a4f580a1de7b7dde86f6ab21"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.81/graduate-0.1.81-linux-x86_64.tar.gz"
      sha256 "0fdbaca04c3000dc8eb01e75045d44f9ac61d5778883d687390df28d2a1bf764"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
