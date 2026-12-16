class Lightbox < Formula
  # audience: agent
  # agent-when: Use when asked to design, plan or change a page or screen of an app or website (layout, navigation, a button, a label), before you propose the change; when a task renders screenshots for a person to review, works out a product's flows, or acts on their review; or when screenshots a gate drew never reach them. `lightbox alignment` says which screens they agree with; `lightbox add` records screenshots, feedback comes back as an issue; `lightbox review` waits for it; `lightbox feedback` and `done` read and close it; `lightbox add-text` adds an expectation.
  desc "Puts screens before a person for review and brings their feedback back as issues"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.142"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.142/lightbox-0.1.142-macos-universal.tar.gz"
    sha256 "826ee14797f31830b4f541b5987c1d3034e3d5fadb6044b0a096a6dc87663847"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.142/lightbox-0.1.142-linux-arm64.tar.gz"
      sha256 "9bfd9cf89b91f79df4002a3589f6d6094d0a72046f87f2e0c9fd70daf894ae9d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.142/lightbox-0.1.142-linux-x86_64.tar.gz"
      sha256 "df10b8c68abd05e5c4326a5de666bd69da486498b4dc60de8aecabd5a281848f"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
