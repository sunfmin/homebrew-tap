class Slimfit < Formula
  # audience: agent
  # agent-when: Use when a task asks to keep a codebase small or its tests few, fast and strong, i.e. to run or fix `slimfit check`, take the next task from `slimfit next`, ratchet a baseline, pick or record mutants of a change, record a change's growth, or set slimfit up on a repo or a host.
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  version "0.1.251"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.251/slimfit-0.1.251-macos-universal.tar.gz"
    sha256 "5ae6b9000279c0621c17c05b3e735ab8fdfabf0a5ffdf1e89a460aadd2bba238"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.251/slimfit-0.1.251-linux-arm64.tar.gz"
      sha256 "08b5745713d6043ad3ea313f416fcc1ebb32c882fd92ad1ea79645f4a903a398"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.251/slimfit-0.1.251-linux-x86_64.tar.gz"
      sha256 "88c1164b9a24aa7de03a07fc777891132eae6b2d1d0e212a40dcfd8aa575ecc8"
    end
  end

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
