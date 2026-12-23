class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.249"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.249/slimfit-0.1.249-macos-universal.tar.gz"
    sha256 "9ac07310d493a18c24169c3d65f6f25d2edf49e1d8f39a40f0bc0196cd05629a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.249/slimfit-0.1.249-linux-arm64.tar.gz"
      sha256 "c5b6684e1f0930d9c4eb3000e677e62e5cecc2b96e2f236a67a7c63b0f9fc256"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.249/slimfit-0.1.249-linux-x86_64.tar.gz"
      sha256 "0853468fdc984a94fe2390d6d12772afce466669963427ca69d9bfd7118406db"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
