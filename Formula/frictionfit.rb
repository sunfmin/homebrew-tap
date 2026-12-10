class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.68/frictionfit-0.1.68-macos-universal.tar.gz"
    sha256 "950ec11cd08a019fb377cfc3c2834aca2eaa304849bbdd4022bb98d12634be05"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.68/frictionfit-0.1.68-linux-arm64.tar.gz"
      sha256 "13cde2d18986f0031d383756677e183dcd8b4dcb3714d9cdc8126690bad2904f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.68/frictionfit-0.1.68-linux-x86_64.tar.gz"
      sha256 "b14b6a7b12a71aa821b82e624e2346796e217d008cc7e36548ad746e4548f204"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
