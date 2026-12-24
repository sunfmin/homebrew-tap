class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.223"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.223/tide-xcode-0.1.223-macos-arm64.tar.gz"
    sha256 "f5bd0018cbbfae4e9ddb1c22ca145aca3e1b40dd2aec64c5b244e5b1db171e71"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.223/tide-xcode-0.1.223-linux-arm64.tar.gz"
      sha256 "98124f293c791645343c34c2952cb196518db9b7df88ea4c54a49c0f89d6ea9d"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.223/tide-xcode-0.1.223-linux-x86_64.tar.gz"
      sha256 "b3f123fa56975ae43bf26cefced76cf93f08d70e94e81f2a77fa2c4fbdd3a737"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
