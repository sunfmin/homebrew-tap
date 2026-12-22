class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.190"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.190/tide-xcode-0.1.190-macos-arm64.tar.gz"
    sha256 "19837c688b69de0ea97a3991ce4e058feb387f376461001b854e5e351176da78"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.190/tide-xcode-0.1.190-linux-arm64.tar.gz"
      sha256 "4cb832802f2a6943fee77341b29964748054fec0770312a9c295ba43a3103c42"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.190/tide-xcode-0.1.190-linux-x86_64.tar.gz"
      sha256 "9204dc807d747d7ec207c4313c74eb67c53c6147c91ffe9dfe4c7688c8e4b89a"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
