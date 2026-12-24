class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.231"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.231/tide-xcode-0.1.231-macos-arm64.tar.gz"
    sha256 "87be48a6667f93d08ced2eb1df30bc1d6b3e84e474d64f39186bfa7e27364ebf"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.231/tide-xcode-0.1.231-linux-arm64.tar.gz"
      sha256 "efacb3fb69c257762d54d117412d8ee12dd9666f79784df37321cd5e241c9e83"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.231/tide-xcode-0.1.231-linux-x86_64.tar.gz"
      sha256 "665f9a42b01517b1014fe0f8649ef756c50a085316878560d1f68dbc36de3bc3"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
