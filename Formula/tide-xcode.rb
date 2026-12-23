class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.216"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.216/tide-xcode-0.1.216-macos-arm64.tar.gz"
    sha256 "4da2b2d368216351d312c429241322a6f367b7a20663df4d7913f7921b60022a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.216/tide-xcode-0.1.216-linux-arm64.tar.gz"
      sha256 "52a6c79bfe1e94bec5332099def3ba91243ac71dec47f36132da9c2ef864912d"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.216/tide-xcode-0.1.216-linux-x86_64.tar.gz"
      sha256 "46445422282e84a9ea83b1ef7af45d74e1c8248d7d24e5ec8cda034aa16482ee"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
