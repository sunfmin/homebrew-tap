class Slimfit < Formula
  # audience: agent
  # agent-when: Use when keeping code small or tests few and fast, speeding up a slow gate, or when `slimfit check` fails.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.265"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.265/slimfit-0.1.265-macos-universal.tar.gz"
    sha256 "ae46b882d865fafccfdb70ef036bf9f118d5a907e24e0291d9af62b0a7233197"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.265/slimfit-0.1.265-linux-arm64.tar.gz"
      sha256 "5716637d98c1b1f04f3b8510ce6cd6f6e46951fd8394a561027d22f3245e6435"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.265/slimfit-0.1.265-linux-x86_64.tar.gz"
      sha256 "28d25eb337ba8ebfa891274e3ddd95a11ab7aac92640d12e5e89e34f4effb512"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
