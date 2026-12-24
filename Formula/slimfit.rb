class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.257"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-macos-universal.tar.gz"
    sha256 "f63130ed64e4243ff460593b4cb68aca2cb75c18fd7d99e946ab12a1dda1c72f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-linux-arm64.tar.gz"
      sha256 "1259abb3f767ac7ce22cc73e7c7ce860fb96a242247342965f5c86f924d8fb86"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-linux-x86_64.tar.gz"
      sha256 "39fbb18bffffe7c4fb56111185d9ddf1f1ab4df7a812207169c022c4e864d7d5"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
