class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.195"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.195/tide-xcode-0.1.195-macos-arm64.tar.gz"
    sha256 "4ae645ba29f629e1506ae98ed3da74327a9dd3c29ef6b7ba4860492c903ddcff"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.195/tide-xcode-0.1.195-linux-arm64.tar.gz"
      sha256 "2fa32afc17975562c8320f13b4d0912fd258d4e9d9eb87177bc11e5d29177d6c"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.195/tide-xcode-0.1.195-linux-x86_64.tar.gz"
      sha256 "8d7ee356acd773964b1e6d01ce339c2bba64830f9d371490d911398a93934825"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
