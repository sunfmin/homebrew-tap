class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.106"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.106/lightbox-0.1.106-macos-universal.tar.gz"
    sha256 "cdfc903b4e9821452b2b3b49046fbbf61e19d155cf6e03436150166cab5b13ef"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.106/lightbox-0.1.106-linux-arm64.tar.gz"
      sha256 "0b4b5cfacd80f443bd5194eca867305cb3fbb53d1a30c1a7d25288032f54099f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.106/lightbox-0.1.106-linux-x86_64.tar.gz"
      sha256 "782acb6e68cfa9e33cdf0233e20d4402b5b7425a6dfa40d77eebf9b9b3e7c765"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
