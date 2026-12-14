class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.124"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.124/lightbox-0.1.124-macos-universal.tar.gz"
    sha256 "0d8dfb0764303dd28ca511fb835a61dc5a7753de096912652aa694f5470e6ab4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.124/lightbox-0.1.124-linux-arm64.tar.gz"
      sha256 "d35b934146cad2e6e4709a29f96d496d198199c16c08586184a922eb6131c8d9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.124/lightbox-0.1.124-linux-x86_64.tar.gz"
      sha256 "b2eb5ed9c1b52672f493d55f76790934a240c78452e07dbb60df310b62dc80f9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
