class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.57/graduate-0.1.57-macos-universal.tar.gz"
    sha256 "fc7d3f8c4ef48e047100a9558e2af50846c88dc151df93f89a01381e7ada0ff5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.57/graduate-0.1.57-linux-arm64.tar.gz"
      sha256 "83a723de9150b33371033ed6629b6918ad8bfda3cde07ec48c285aa13d3b03f0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.57/graduate-0.1.57-linux-x86_64.tar.gz"
      sha256 "70252aff870179d6ab395f59ead8c59be50f952259b3c5d4380708b87073de71"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
