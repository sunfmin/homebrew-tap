class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.241"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.241/slimfit-0.1.241-macos-universal.tar.gz"
    sha256 "95e39b87410b97688b9917dcd065922108fa249a438936497afcd2d34bf2ee5f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.241/slimfit-0.1.241-linux-arm64.tar.gz"
      sha256 "2500a3b0678f9323bb6185d44ea8d4a2b7f85ea5cb5345013dd9099cec0b5f00"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.241/slimfit-0.1.241-linux-x86_64.tar.gz"
      sha256 "8760cc4f302074b48c113292d2f6f3870652606d1c413efb15e80102d2b36a23"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
