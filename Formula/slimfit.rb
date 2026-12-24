class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.255"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.255/slimfit-0.1.255-macos-universal.tar.gz"
    sha256 "ba6d3abd921f00f295680168949ff4b27ae681b8201e81e6d009e914af431c17"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.255/slimfit-0.1.255-linux-arm64.tar.gz"
      sha256 "b8d3b778fd6b668b715161aa165c0f71301abd238317450b6404860a85542f50"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.255/slimfit-0.1.255-linux-x86_64.tar.gz"
      sha256 "1632de3e3754a958693983e02e6a8c55e000927ca5d2c837d3f888832bafc311"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
