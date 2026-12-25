class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.260"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.260/slimfit-0.1.260-macos-universal.tar.gz"
    sha256 "ebe150642d5845b1233a73b70379927a170ec9c16b704913a2a4f527eea0f4bd"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.260/slimfit-0.1.260-linux-arm64.tar.gz"
      sha256 "5073630645a5301d0f302b508cb560c6a2e665edc73a06bcb86e89c698a03c7b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.260/slimfit-0.1.260-linux-x86_64.tar.gz"
      sha256 "5d5849ae562510909101fc100da1650e318d8fd26891bcbf2a8c7eb94e06a206"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
