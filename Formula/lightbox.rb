class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.126"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.126/lightbox-0.1.126-macos-universal.tar.gz"
    sha256 "d130a0847e590e9c487bf98b0f6da4a804fe5ef95a52326902b4613ebe2d7104"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.126/lightbox-0.1.126-linux-arm64.tar.gz"
      sha256 "12bcf92bdbf095c89b17578f4ce68f52498772c5e0be0c1e3e79ff258f531b90"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.126/lightbox-0.1.126-linux-x86_64.tar.gz"
      sha256 "cd09389dd395c2c3689df56d906103cbd359dcf4f1906f3a7a5f1adb98b95f0b"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
