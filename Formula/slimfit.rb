class Slimfit < Formula
  # audience: agent
  # agent-when: Use when keeping code small or tests few and fast, speeding up a slow gate, or when `slimfit check` fails.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.267"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.267/slimfit-0.1.267-macos-universal.tar.gz"
    sha256 "7102edd5e86aeb381cabe147fa574e373dd7a9a4d483cc4cfe0de0857268ab33"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.267/slimfit-0.1.267-linux-arm64.tar.gz"
      sha256 "87c75d611a90b0b0d6ec5f31319d298ef720446ce47b98045ec13cd6ab37bfa2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.267/slimfit-0.1.267-linux-x86_64.tar.gz"
      sha256 "ce548813f928d6f2a27a2e6fbf7ce94ea40db74b53a386df68b634af0c4f03c1"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
