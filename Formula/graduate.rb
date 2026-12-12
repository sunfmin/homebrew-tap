class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.86/graduate-0.1.86-macos-universal.tar.gz"
    sha256 "12d68129d7df9e2647dac2f935c9af81f1f9f7576d9861bff9c004820628a2e8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.86/graduate-0.1.86-linux-arm64.tar.gz"
      sha256 "230c29451a22a3518c4fad5b7d18b8566aa899006c4f8437733e4203793b6fa7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.86/graduate-0.1.86-linux-x86_64.tar.gz"
      sha256 "0960c2a53fae3ede28f7c5a6d418a7eeb0424686c111176bb61d370682841cc3"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
