class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.209"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.209/tide-xcode-0.1.209-macos-arm64.tar.gz"
    sha256 "963fef5fe245111e155eb9fe9ce6e0be4639652b271dd1484d6bfed06885b0fa"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.209/tide-xcode-0.1.209-linux-arm64.tar.gz"
      sha256 "25f04e66928371f4649e5743087b8473bc074800d21b28d63ebaf496ccc81f08"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.209/tide-xcode-0.1.209-linux-x86_64.tar.gz"
      sha256 "1482321cf55660cefef830f08166676c0dfc814200fd6b3efef8b0dea5c6cce6"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
