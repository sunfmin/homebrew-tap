class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.194"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.194/tide-xcode-0.1.194-macos-arm64.tar.gz"
    sha256 "90a111f2c885fe97124d1a1a94ed31a54a335a2a3eb6a4df04f09193fc347cbe"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.194/tide-xcode-0.1.194-linux-arm64.tar.gz"
      sha256 "07af9ec68d4caa46192173926730f9a559f545d02e01f7c72ef7bd6c5c9243b3"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.194/tide-xcode-0.1.194-linux-x86_64.tar.gz"
      sha256 "9f98835223be62a2fde8c3e8764a188a8b0c1b60629ddb36c3a78c6a3de66245"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
