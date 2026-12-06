class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.41/graduate-0.1.41-macos-universal.tar.gz"
    sha256 "99aaf54002fdb008075340141d534ff775b5746f9b308cd97405b1846034122b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.41/graduate-0.1.41-linux-arm64.tar.gz"
      sha256 "195bdfb940bc0556c34a51ba10e2de110136c5122a90a03247017365bdad5566"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.41/graduate-0.1.41-linux-x86_64.tar.gz"
      sha256 "bb66cc36c35ada1305c0196616a30d91a49439f29920a58289450a8395d98aac"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
