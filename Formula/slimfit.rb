class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.257"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-macos-universal.tar.gz"
    sha256 "f4e65071300285a1c4b8760f220c5842b9d7d02bab79729c4de4608f230961bd"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-linux-arm64.tar.gz"
      sha256 "ddc9657b0efef4c70638a0d4d72a60917bbbe6953bdb15f2eb00cc8e5f4e8ff0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.257/slimfit-0.1.257-linux-x86_64.tar.gz"
      sha256 "4a63966f92b00511a16714427875816c3d93734327156c2d7cf4148c3108774b"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
