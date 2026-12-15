class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.131"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.131/lightbox-0.1.131-macos-universal.tar.gz"
    sha256 "9f4aa80101433b29c256dfc018cb11577603699459ecb791a0420e2117eec30a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.131/lightbox-0.1.131-linux-arm64.tar.gz"
      sha256 "2aad0ae7b676691af7ced3123ecf0b3cf2a8b77ffc3df2233e6d132d6175ec6b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.131/lightbox-0.1.131-linux-x86_64.tar.gz"
      sha256 "d52a8dcbd46c28650a4c703452a83f488986a72dc44ea81164034db7fc1ee587"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
