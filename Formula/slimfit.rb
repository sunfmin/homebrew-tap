class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.238"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.238/slimfit-0.1.238-macos-universal.tar.gz"
    sha256 "31a8fdcb24ef5f4c44a3cedfb6edfb3a834a0590168736209eb8815c7de99b7b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.238/slimfit-0.1.238-linux-arm64.tar.gz"
      sha256 "66e8ea6d91288c0a15f50fa5b45372853a6d639476cce644c3c3068c2960e5cb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.238/slimfit-0.1.238-linux-x86_64.tar.gz"
      sha256 "96efd48c348bf8bd651471c15597a9b486226ea9c27cc05469a54b1d1273ab13"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
