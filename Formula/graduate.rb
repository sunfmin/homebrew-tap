class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.27/graduate-0.1.27-macos-universal.tar.gz"
    sha256 "83a38f1cd7e0931343c700ccf2c777a9af08729404b94a738eba2593e2dd4023"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.27/graduate-0.1.27-linux-arm64.tar.gz"
      sha256 "43679cbf10bc1b2bb28237529a50d6f338a4d151f31d1efb3aced62fbdc2d12e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.27/graduate-0.1.27-linux-x86_64.tar.gz"
      sha256 "9d968a5c9acf490fd91ba446cc0b2586d96683a45a7e412168fcff5be76081bd"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
