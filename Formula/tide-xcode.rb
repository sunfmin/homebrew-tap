class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.215"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.215/tide-xcode-0.1.215-macos-arm64.tar.gz"
    sha256 "7462930ef6cd77bef1fde0601cc40973321fd8438ec5a3fa054b51fdea3baa28"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.215/tide-xcode-0.1.215-linux-arm64.tar.gz"
      sha256 "d6af226ef096791845e1b8b6a859f12cb8a4a271ee36634fb768e7410a579758"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.215/tide-xcode-0.1.215-linux-x86_64.tar.gz"
      sha256 "e415833a428d2751ff06e1a002e3f694d060966f66518a0e19554a5d4f884f95"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
