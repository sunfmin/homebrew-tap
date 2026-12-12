class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.84/graduate-0.1.84-macos-universal.tar.gz"
    sha256 "7296b7cff7cdd6e3ac68b48b9d43458cadb40f094f1ae12afeb8377dc873c43f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.84/graduate-0.1.84-linux-arm64.tar.gz"
      sha256 "7f0df7403814137beff9cdb565151e5f335af64236078189522f5aeef4a86721"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.84/graduate-0.1.84-linux-x86_64.tar.gz"
      sha256 "9f4a2594fbbda98d029e73d3273423865b9ed10348ea314a66caeb6ba5fc6205"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
