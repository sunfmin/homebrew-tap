class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.67/graduate-0.1.67-macos-universal.tar.gz"
    sha256 "430923f76dca51dc37e61e6fcdef3ca8f1d219b2951a18172d26547471623313"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.67/graduate-0.1.67-linux-arm64.tar.gz"
      sha256 "d079084453448fde7d5b951941c2365d09abfc2b5bba518d2161088ec85a3c19"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.67/graduate-0.1.67-linux-x86_64.tar.gz"
      sha256 "05443a825fbc4af9801add6ad1ab3d3defeed987eb3e95c89d04b85f4baae801"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
