class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.7"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.7/frictionfit-0.1.7-macos-universal.tar.gz"
    sha256 "08489246325bc201fb7e93afa469b723999797401c3218eb93ba464abee9a527"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.7/frictionfit-0.1.7-linux-arm64.tar.gz"
      sha256 "719405446c4772aa411bade813419eb405f376924ba7e71fb30a3cf71af15f63"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.7/frictionfit-0.1.7-linux-x86_64.tar.gz"
      sha256 "36c4f74bdd27815a23da32a71b2450bf4a27bc74cdae357fe222514262e27124"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
