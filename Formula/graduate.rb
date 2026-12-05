class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.15"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.15/graduate-0.1.15-macos-universal.tar.gz"
    sha256 "fd447bdff9756577dc389c7bf6af75c84d15d32f904171f7dd9783f913487009"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.15/graduate-0.1.15-linux-arm64.tar.gz"
      sha256 "d6d5838aed5b2ba810fdea5abcd8b63ce1d4589e06b465569fb690ac09ffda22"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.15/graduate-0.1.15-linux-x86_64.tar.gz"
      sha256 "3203e805f002cdb998763c6f7731a28f3961537db5ae88e851e879eb0d45bdaf"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
