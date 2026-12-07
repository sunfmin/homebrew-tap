class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.43/graduate-0.1.43-macos-universal.tar.gz"
    sha256 "5aa1ac528f438047fdc92495dff04d0532fb2a088b77384d50de1b0dbacadc3c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.43/graduate-0.1.43-linux-arm64.tar.gz"
      sha256 "70cb215054197f8ce76a868dd7c673fdeb0b30ca4ee7b90f760a97a3cf1cbe01"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.43/graduate-0.1.43-linux-x86_64.tar.gz"
      sha256 "24bb76cc1c882754fd224b5e45ef777f41d64d16e94b0dcd60e27f0ba54a8b5e"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
