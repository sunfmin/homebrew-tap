class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.118"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.118/lightbox-0.1.118-macos-universal.tar.gz"
    sha256 "acc378c521d80011c5a51f580136661ac3720f00d1eaeb43274a49fa0f29fdfc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.118/lightbox-0.1.118-linux-arm64.tar.gz"
      sha256 "1477563dff8a365c1296a4343e7047eb5e40657a1a8190af4b4c0d12a3e35808"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.118/lightbox-0.1.118-linux-x86_64.tar.gz"
      sha256 "47fc468a2a5b253877d1878ea4dad94ed05c574cdd6a1ac1b2b262013b3c78c4"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
