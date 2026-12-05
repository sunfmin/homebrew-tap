class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.5"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.5/lightbox-0.1.5-macos-universal.tar.gz"
    sha256 "6d224803df17c8ad2effc8cc06b21040c53d097ae7c21416bcccbe97cc2b5c05"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.5/lightbox-0.1.5-linux-arm64.tar.gz"
      sha256 "cd581f7feec22a4253b2b45361ca61b273046a17cb5d86df446269a16e546d9b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.5/lightbox-0.1.5-linux-x86_64.tar.gz"
      sha256 "5067413db9dff2c18823c060ae62aede6017d932c41d414a2e1ff5dac31d1198"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
