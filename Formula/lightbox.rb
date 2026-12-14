class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.122"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.122/lightbox-0.1.122-macos-universal.tar.gz"
    sha256 "78dbb67aeb2e8e69941a66bc76b60fd7e2c5a055df30c845d2af9f77100fcacf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.122/lightbox-0.1.122-linux-arm64.tar.gz"
      sha256 "e687ef6de948d4b8a63c1b3c9c05210597b4e3932a588914ed7e89eeb36cf470"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.122/lightbox-0.1.122-linux-x86_64.tar.gz"
      sha256 "22d0e3a4da5034e8cf929170f69f78cb6589ec371bb180fffcec543b8384728c"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
