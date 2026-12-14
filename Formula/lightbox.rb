class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.130"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.130/lightbox-0.1.130-macos-universal.tar.gz"
    sha256 "fe572f4f60130ec1af109f0a8c312e458b06a9d4d25b48baa754d74e3080daf9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.130/lightbox-0.1.130-linux-arm64.tar.gz"
      sha256 "c8d5f1e052adebab95433d1601b46b80b14744cc70c9a60ff5107d08e40f7061"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.130/lightbox-0.1.130-linux-x86_64.tar.gz"
      sha256 "2a659490d716ff582f0856ab42c11b29f821fd89cf0c7e7c91e8c813a0419ebd"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
