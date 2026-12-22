class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.203"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.203/tide-xcode-0.1.203-macos-arm64.tar.gz"
    sha256 "a45a98bd599668b9d6cfb61aa4627f1b57ae4927f95868d56e431898b61d8491"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.203/tide-xcode-0.1.203-linux-arm64.tar.gz"
      sha256 "f42481a2210cd8d386d3d7b40237274fe4c4026e14ba7b8ff04fd5fb5e0b1af9"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.203/tide-xcode-0.1.203-linux-x86_64.tar.gz"
      sha256 "621b64191a4da074fb55f73600ca39677b5dc9f49fca2469499d624fb8863790"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
