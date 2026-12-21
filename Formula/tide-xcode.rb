class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.186"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.186/tide-xcode-0.1.186-macos-arm64.tar.gz"
    sha256 "85e242d0a72b20ee66fdddec0ce7ba35816b98e82398edab7227257438709798"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.186/tide-xcode-0.1.186-linux-arm64.tar.gz"
      sha256 "b51aaab580a36f8182d018620dd2d49cdaee06e9b2b1638580e701594084a991"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.186/tide-xcode-0.1.186-linux-x86_64.tar.gz"
      sha256 "176129003ee83d727033f1dba3f76beff792d7c964ea53de43ba5e02cce3e000"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
