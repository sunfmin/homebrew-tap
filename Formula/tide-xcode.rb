class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.225"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.225/tide-xcode-0.1.225-macos-arm64.tar.gz"
    sha256 "30beb0244fc24091956f51640aaf8b9e03c124a3f6774b0652d36cd98e5c46fa"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.225/tide-xcode-0.1.225-linux-arm64.tar.gz"
      sha256 "a878a128596dee74e981cc75650c53af8d91fc2735c70eddc9b78115ed105066"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.225/tide-xcode-0.1.225-linux-x86_64.tar.gz"
      sha256 "ef7f0fdfe3f9f20487c9904059628f37f1ec17de6cb96ab832ac7c8faf8be78a"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
