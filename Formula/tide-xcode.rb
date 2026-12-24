class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.224"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.224/tide-xcode-0.1.224-macos-arm64.tar.gz"
    sha256 "8be43b94cee711fe9eb77eb59e401eec4acf8e99aca7920926240028cf44987e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.224/tide-xcode-0.1.224-linux-arm64.tar.gz"
      sha256 "537864fe63d0d0601ad0e4d7a4f04598f38d0916971198ef78976c4b8bfb4f16"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.224/tide-xcode-0.1.224-linux-x86_64.tar.gz"
      sha256 "848d4d744ecda72ab8ff5f55415b8344e8d039c42f1c2a55b945d16b72b6c2a5"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
