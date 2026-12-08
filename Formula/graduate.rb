class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.63/graduate-0.1.63-macos-universal.tar.gz"
    sha256 "a71efd5452d2ea38d760f43c18bcf88d4dfde074c8ac682f0b5828ca6a5b8037"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.63/graduate-0.1.63-linux-arm64.tar.gz"
      sha256 "cfa1bca50689be9879dcef4617ac3b91e88fb7d51f6f6155998dab384fba406f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.63/graduate-0.1.63-linux-x86_64.tar.gz"
      sha256 "84ce50a058b7ea595640f02ddbb7249de433d57880615372c79091d90e6678ee"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
