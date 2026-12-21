class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.188"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.188/tide-xcode-0.1.188-macos-arm64.tar.gz"
    sha256 "f5559bbe996bfd05c0d54ed2bc461f9676f6ef1b10604eaba8f1daa646b858e9"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.188/tide-xcode-0.1.188-linux-arm64.tar.gz"
      sha256 "45e209a757e7e0f747f30c1f73b606eb87cbb56531e3ebbed9abac1b7d97c6b3"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.188/tide-xcode-0.1.188-linux-x86_64.tar.gz"
      sha256 "59fbf9cd84d70898f8e5b8aa02d2c97d7f6ffae0e0f4f26eed8b7b7c932194db"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
