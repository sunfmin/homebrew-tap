class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.187"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.187/tide-xcode-0.1.187-macos-arm64.tar.gz"
    sha256 "8d982172b0e7a0f268bec65421b8d2e0af442054ec4d440ea0616d19f994583b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.187/tide-xcode-0.1.187-linux-arm64.tar.gz"
      sha256 "98d3d51870baa56b603296798666171cb9d5f652e50d29ecccea4a6cad8b754a"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.187/tide-xcode-0.1.187-linux-x86_64.tar.gz"
      sha256 "eaa9a7477797efd540ea4296e060653062e10747240b2560fd5237fdf9d7036c"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
