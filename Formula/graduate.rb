class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.66/graduate-0.1.66-macos-universal.tar.gz"
    sha256 "3cb9a530f6dce07346561bf603f18a3781f557c582d4143f0fd43e3307861008"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.66/graduate-0.1.66-linux-arm64.tar.gz"
      sha256 "4f10d57e062dabd80a4da78b990e0fba3c8992a7bd3c7192e0bf3bd15fea4e85"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.66/graduate-0.1.66-linux-x86_64.tar.gz"
      sha256 "7091e687e2feb90e2bc540e3cf839439939e9a0186ef38a84c2907d90f3af405"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
