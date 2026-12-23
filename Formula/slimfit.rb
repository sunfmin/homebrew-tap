class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.246"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.246/slimfit-0.1.246-macos-universal.tar.gz"
    sha256 "b10cb3191caa0be338ae04c803357c449d76d903ab471037cfc00bd339d30cd1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.246/slimfit-0.1.246-linux-arm64.tar.gz"
      sha256 "5e0213afacbee980d5efb397d6f2dbcb46f1847d92ce3284adf6415e572aef28"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.246/slimfit-0.1.246-linux-x86_64.tar.gz"
      sha256 "96544d544da072fa4c6f74d70604930a979ed5d9e2cb273f6346386d41b4fd7e"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
