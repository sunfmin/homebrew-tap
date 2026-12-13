class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.117"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.117/lightbox-0.1.117-macos-universal.tar.gz"
    sha256 "f02c19d46fc3bb13e77d51cf96eef67685df9a8119aff75127e699ce45678312"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.117/lightbox-0.1.117-linux-arm64.tar.gz"
      sha256 "1ab045bca27338bfa2580bfda4553753321858d1428d50c615709020b7c08eae"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.117/lightbox-0.1.117-linux-x86_64.tar.gz"
      sha256 "5030eb34e454e965d4582dc574a8e9bfe8789c5824240a952b8bc96f4e94f06e"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
