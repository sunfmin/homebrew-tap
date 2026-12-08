class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.58/frictionfit-0.1.58-macos-universal.tar.gz"
    sha256 "0467894f7be96f7783e1780bd6967475d32c8b69dac8aced7735d31d9dd716d3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.58/frictionfit-0.1.58-linux-arm64.tar.gz"
      sha256 "8ab87bfb6826f3b9943f1af02d9dd3c49154e5877b356247e29b921c8aeb33cd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.58/frictionfit-0.1.58-linux-x86_64.tar.gz"
      sha256 "0859b3a843da477c4a1739013c3d38ad80af40ffaf67027ac5cb0bfdd1044259"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
