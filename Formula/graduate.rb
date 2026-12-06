class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.35/graduate-0.1.35-macos-universal.tar.gz"
    sha256 "52f306f31a05736dbb5846e0c5f088f315ed48b4263168cb90b6c3583ef1c430"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.35/graduate-0.1.35-linux-arm64.tar.gz"
      sha256 "80f2d64f10d5b4801b458a65df9af98bdbe3abb72533862b6f3f8b6eea11b6f1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.35/graduate-0.1.35-linux-x86_64.tar.gz"
      sha256 "f78a3ff991f1cf6f99bc2c40a9a522fc513063a571bfeea5141d0dea56ccb26d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
