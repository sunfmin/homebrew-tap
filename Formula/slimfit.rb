class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.252"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.252/slimfit-0.1.252-macos-universal.tar.gz"
    sha256 "768ebaf53568affdfbb0201cc456a536de3a303a1e34145173096042e05173ad"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.252/slimfit-0.1.252-linux-arm64.tar.gz"
      sha256 "4fa70a51a1635c3f412e7c2039f7ac843b6df7c0d85cee2b78e6d5006c83eb2b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.252/slimfit-0.1.252-linux-x86_64.tar.gz"
      sha256 "e4ff250b54530c71eefd3f155702afe2fcec2ab149d796dda91f3ff64c00bdaa"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
