class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.193"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.193/tide-xcode-0.1.193-macos-arm64.tar.gz"
    sha256 "1f07ef8e2d51f55d8c7a951769a4aa54ccf138e4856aa1e5ec9b6dd7e37f6c48"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.193/tide-xcode-0.1.193-linux-arm64.tar.gz"
      sha256 "3cea5bfb83922bfb55dae131643aa349a75950d456554e7b969929874b7d2f50"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.193/tide-xcode-0.1.193-linux-x86_64.tar.gz"
      sha256 "aa91c81238e5ca21357ca0c4f2d0bf585bdbbb905265bb6115a4fd378cbf4b32"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
