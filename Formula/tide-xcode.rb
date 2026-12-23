class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.210"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.210/tide-xcode-0.1.210-macos-arm64.tar.gz"
    sha256 "d866f8885811e28010fbb7c71db1769f39f47d23d9d5e21810b61d5e5ca60985"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.210/tide-xcode-0.1.210-linux-arm64.tar.gz"
      sha256 "d91d5c765cc9fafe6cc471e2a95d89c25a0dded391bc8b62639a778002b0be33"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.210/tide-xcode-0.1.210-linux-x86_64.tar.gz"
      sha256 "3dc64f7e3cf2c71a08c63f040405166c99503ad0e2701249bba733d300856133"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
