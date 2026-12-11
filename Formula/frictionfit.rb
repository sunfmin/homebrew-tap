class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.71/frictionfit-0.1.71-macos-universal.tar.gz"
    sha256 "b674102eccedba8f4e843700af00cb4e936f5e578e1f8ddf64133221fe566f7a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.71/frictionfit-0.1.71-linux-arm64.tar.gz"
      sha256 "879ac0f8caa9cd767b2911af5a0f4037e7790d9937d584cd63b1bc1b9113d4cc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.71/frictionfit-0.1.71-linux-x86_64.tar.gz"
      sha256 "350926d42ce89ceda810299d433f552bc6017ea0bc63619f2b4f99dd65184688"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
