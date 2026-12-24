class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.256"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.256/slimfit-0.1.256-macos-universal.tar.gz"
    sha256 "0899d2cf5ac57f6390cbb86a31791053eb9c690eb78a58cb5308ce6596b51460"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.256/slimfit-0.1.256-linux-arm64.tar.gz"
      sha256 "0bc9ed53c4850902f364b60cc2f9688f24139173149df619d178ac054912b764"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.256/slimfit-0.1.256-linux-x86_64.tar.gz"
      sha256 "3f624695f93ed596c16b9c79f4e2168540cf5a15ac8438a50fb5fa87f9787cc5"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
