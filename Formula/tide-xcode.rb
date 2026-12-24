class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.229"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.229/tide-xcode-0.1.229-macos-arm64.tar.gz"
    sha256 "477f8cd498a5a51eac1a0ef8c8828e5ccd41b3cf0806e66ce82e4d935587520b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.229/tide-xcode-0.1.229-linux-arm64.tar.gz"
      sha256 "d91ab7267fcb4ba11334498b87be69ceadcace23d7895f565f57beec388a4a8f"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.229/tide-xcode-0.1.229-linux-x86_64.tar.gz"
      sha256 "31438781eddbfeb678e76d95ba665b8a80983a8cf0839897a8269fdc192eb777"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
