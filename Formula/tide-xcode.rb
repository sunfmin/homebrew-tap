class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.220"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.220/tide-xcode-0.1.220-macos-arm64.tar.gz"
    sha256 "934dbf4411d2725cffeb77b66b6e9b58efb04a517b6debf81eb4df90c72efd61"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.220/tide-xcode-0.1.220-linux-arm64.tar.gz"
      sha256 "866b29334afd2aae01b2c73ec21bdfaa03715990ab00ab9f149d5f9f5fba8f26"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.220/tide-xcode-0.1.220-linux-x86_64.tar.gz"
      sha256 "d4db6e00092c1b2eaefb85964de968758aa5ef4323898c90158b7c641b9cd5d7"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
