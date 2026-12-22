class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.198"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.198/tide-xcode-0.1.198-macos-arm64.tar.gz"
    sha256 "529761e94a5a9343ee5741f16e4fb66cd711c725ca73103b546efc5cf628a4bd"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.198/tide-xcode-0.1.198-linux-arm64.tar.gz"
      sha256 "95e025337b13c52e52d25fac51be56ddf267706b57d4b6e068fcb2de39007a7d"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.198/tide-xcode-0.1.198-linux-x86_64.tar.gz"
      sha256 "bfddc12532d7b0f12b1149c6f8c41ca7b601c8d3c4e085689178fc0d23a1c753"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
