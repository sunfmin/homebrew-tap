class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.244"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.244/slimfit-0.1.244-macos-universal.tar.gz"
    sha256 "89e5b21ac00254f79bed6b8ff98c0fc3ba2e26ddaf63a12375643ed5f3fb42f0"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.244/slimfit-0.1.244-linux-arm64.tar.gz"
      sha256 "8a120d83fd11ef93fb051d19162f46fa5a8bdbebd5aa40ddd0c087a0765b27c7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.244/slimfit-0.1.244-linux-x86_64.tar.gz"
      sha256 "6d0a0ce861d7e36381bfe7e4fdebcdbc35f3d39110647fbadee9e7b1d2955601"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
