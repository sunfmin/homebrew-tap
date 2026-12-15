class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.137"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.137/lightbox-0.1.137-macos-universal.tar.gz"
    sha256 "ca970b0503481546551d8271fb193cf385e56602c628187590396894d612e9b2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.137/lightbox-0.1.137-linux-arm64.tar.gz"
      sha256 "f2ddbbcbc11955a05169d91c7dcf1ca1a472f820ba02c2f1ac456c9f80fff244"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.137/lightbox-0.1.137-linux-x86_64.tar.gz"
      sha256 "4199ccace6c7707a0fe3ebf008f796c42e98e31e41c7a04a1558488a26d5cbcf"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
