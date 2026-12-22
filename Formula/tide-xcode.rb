class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.201"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.201/tide-xcode-0.1.201-macos-arm64.tar.gz"
    sha256 "b289699b46ffa7940f5d3807b3b7023e0b8663a695981130e03ad8ebcfa03ae2"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.201/tide-xcode-0.1.201-linux-arm64.tar.gz"
      sha256 "ffa678e41bb6c14788c17871c12fa55ecf79e637cd5849e20a56c3dcb7b1f6d8"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.201/tide-xcode-0.1.201-linux-x86_64.tar.gz"
      sha256 "6a654ec06204ad0b9c17a70078c12baa0c5f8f0f7c5066d41bd9b5b107fdc482"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
