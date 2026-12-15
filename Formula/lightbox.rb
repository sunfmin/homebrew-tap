class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.135"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.135/lightbox-0.1.135-macos-universal.tar.gz"
    sha256 "91709b5e385330f9dc37c7a02958437b6447f1c6502514e107e5e06f810fdf34"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.135/lightbox-0.1.135-linux-arm64.tar.gz"
      sha256 "0113580bd78bce7b75d679d0edc06e400670a51c8ecb7713536bc4b5f2c8de42"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.135/lightbox-0.1.135-linux-x86_64.tar.gz"
      sha256 "74abdbd81cc53a0d3e35c274d5270016991af7ee936ef6ffe34d00e7bd1fcf34"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
