class Lightbox < Formula
  # audience: agent
  # agent-when: Use when a task changes a screen or renders screenshots for a person to review, works out a product's flows, or acts on their review: `lightbox add` records them, every version of each, by repo and path, and the person's feedback comes back later as a factorium issue; `lightbox review` waits for their review and prints it; `lightbox alignment` says which screens they agree with, before you change one; `lightbox add-text` adds an expectation for them to accept or ignore; `lightbox feedback` and `lightbox done` read and close what the person said.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.125"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.125/lightbox-0.1.125-macos-universal.tar.gz"
    sha256 "d23017a311d0611d0a40d35ddb45cb8cc4d41bd745a60c15b32cea648d3bff83"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.125/lightbox-0.1.125-linux-arm64.tar.gz"
      sha256 "0af1ce3b9986fa3a106b737c9c4ace6f79cf0ec389c54daa2a409d159fbffc3a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.125/lightbox-0.1.125-linux-x86_64.tar.gz"
      sha256 "13cae7d5603c45a2ecaeec48eebb5c421f6243ac11aaf8d42244d0aa070164ab"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
