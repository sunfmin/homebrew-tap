class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.189"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.189/tide-xcode-0.1.189-macos-arm64.tar.gz"
    sha256 "7f1405313fc9788d7d0ff80cefa5f80fb86391f9af3206f1bec78149aa499aaf"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.189/tide-xcode-0.1.189-linux-arm64.tar.gz"
      sha256 "1ff63c55367ad114999c5c5b563d8fa09096e189693e45ee3cfb75a5e6502c54"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.189/tide-xcode-0.1.189-linux-x86_64.tar.gz"
      sha256 "46671e7afa25ae820f21aca68351bbaee305dcbeceac54c95977b4060dd54972"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
