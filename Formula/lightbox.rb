class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.70/lightbox-0.1.70-macos-universal.tar.gz"
    sha256 "b4f58a9d9db4e2df61cfe1bd64880b5f805d7290096a0c24fbde80d233b555d8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.70/lightbox-0.1.70-linux-arm64.tar.gz"
      sha256 "dc29b546d55328105676ab004cb3fc50ce28e9cc6ad6af7e411f592703eaebcb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.70/lightbox-0.1.70-linux-x86_64.tar.gz"
      sha256 "e35bb38c7f6ff6dd9dea8a95c3cba589fdaac5875df2ed93662a96f73f767f0f"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
