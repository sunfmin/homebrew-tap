class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.253"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.253/slimfit-0.1.253-macos-universal.tar.gz"
    sha256 "7a85cfd32c48d058b72e9e66a974c6e3ca1f715d479d5b2dd6cb4c50390d9c6e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.253/slimfit-0.1.253-linux-arm64.tar.gz"
      sha256 "b323172fab97a035203289ef8ec5486b284bacb5d2d7661f2e4e15e3d6e4d649"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.253/slimfit-0.1.253-linux-x86_64.tar.gz"
      sha256 "74dff928e6c3980cfbdd1c86036a34b43394c960d107e15de63751251aae77c2"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
