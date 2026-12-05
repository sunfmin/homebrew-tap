class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.22"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.22/graduate-0.1.22-macos-universal.tar.gz"
    sha256 "d63cbfec14d7d7237e3f12c0bb80096e5be3b98be927e7404728c0cc74ef391d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.22/graduate-0.1.22-linux-arm64.tar.gz"
      sha256 "4af0213301c2261bc2e86c3ebe00403379dfe086c13abf1dafbd7f269fc87b2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.22/graduate-0.1.22-linux-x86_64.tar.gz"
      sha256 "daccf8e5c8520d6b41ec22d20a0ba7911c97aab24d21c289a3476271ffd9b05a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
