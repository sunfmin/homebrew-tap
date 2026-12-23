class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.248"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.248/slimfit-0.1.248-macos-universal.tar.gz"
    sha256 "5ecd8fb83725d169bfd161493d125f345379b6b7939c275864cd72351219a356"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.248/slimfit-0.1.248-linux-arm64.tar.gz"
      sha256 "2b360fc6d9ff17f67a81d391f4d9bf2567d2987bea96ef7549077609ffa21cab"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.248/slimfit-0.1.248-linux-x86_64.tar.gz"
      sha256 "bf9c437cb6af90a6a2705d97e3f48f37ab5e07608ec3d0c60fdf2b3ad8093ae3"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
