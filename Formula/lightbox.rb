class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.120"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.120/lightbox-0.1.120-macos-universal.tar.gz"
    sha256 "cce59bbda1e6cd331b00455e09f42360d1045176fe80911670a2dc6a3da330a5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.120/lightbox-0.1.120-linux-arm64.tar.gz"
      sha256 "59e0f8f6b75c16ef16320d9ee45468eee647039de8d99d3e7ddbeccf98f06e20"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.120/lightbox-0.1.120-linux-x86_64.tar.gz"
      sha256 "19d0be47ff2f633fa374e791cefe47976c8f6a4e0a7b19907b6ee4d5da1e8ea9"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
