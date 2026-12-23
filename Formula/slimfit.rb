class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.250"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.250/slimfit-0.1.250-macos-universal.tar.gz"
    sha256 "88fd33f71887056a5d4d9ecc2b6d19b66b4fa1ab4d7266ebb32a4c637728cb5a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.250/slimfit-0.1.250-linux-arm64.tar.gz"
      sha256 "c512e4c8560f4d84349380c668b024cb1dadc8b3981176f5a0938982063dd26c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.250/slimfit-0.1.250-linux-x86_64.tar.gz"
      sha256 "8513ab9ddcc6a5dfae23ee7f19c83322fa636da91038774f1002e6b98ed92fde"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
