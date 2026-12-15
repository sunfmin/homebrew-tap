class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.136"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.136/lightbox-0.1.136-macos-universal.tar.gz"
    sha256 "4e715dd5e3f160a198c1e4804627ea63b3e35b9a4aa1e29b114ba30761e2f7ee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.136/lightbox-0.1.136-linux-arm64.tar.gz"
      sha256 "bb436afe73e29f8b8892c1cd6066b8a4dbdf44a363bf523e5d52d96c0a7ada04"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.136/lightbox-0.1.136-linux-x86_64.tar.gz"
      sha256 "e1dcfbca73b29c76fb5246df396981e72ed1458c86310a7fc09d57ded88ffe82"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
