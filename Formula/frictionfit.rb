class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.59/frictionfit-0.1.59-macos-universal.tar.gz"
    sha256 "0050f23af95ccbbea712f4377610b6aed0ee908e3ef7e560a367dd8040c73caf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.59/frictionfit-0.1.59-linux-arm64.tar.gz"
      sha256 "8840477134fe9443071ef1e33541620be5de9e6be34e2a462f8643091493c791"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.59/frictionfit-0.1.59-linux-x86_64.tar.gz"
      sha256 "313f2ab47b6a76c595a748a323f949b0efbcc7a19d8651544a3ca568a2210615"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
