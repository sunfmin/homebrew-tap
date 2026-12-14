class Diskreap < Formula
  # audience: agent
  # agent-when: Use when the user's disk is full, asks to clean up or free space, asks what takes space, wants a new kind of junk cleaned regularly, or mentions diskreap. Frees disk space on a Mac by Rules kept in a private gist, deleting only what is provably safe (old, unused, git-ignored, not another user's) — build output like cargo target and node_modules, test leftovers in $TMPDIR, caches, data of uninstalled apps.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.11"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.11/diskreap-0.6.11-macos-arm64.tar.gz"
    sha256 "3a027d9c35f9681c7f7a69f2fbb476b50df377ae7e62f2dc95ee650fbdc9cb37"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.11/diskreap-0.6.11-macos-x86_64.tar.gz"
    sha256 "9e592d9fef80bebd700273715de437912017b619f00585282e0ab402f1aa2564"
  end

  def install
    bin.install "diskreap"
  end

  def caveats
    <<~EOS
      diskreap keeps its Rules in a private gist of yours, reached through gh.
      Log gh in with the gist scope once:
        gh auth login
      then `diskreap doctor` names whatever else is missing, with its fix,
      and `diskreap init` makes the gist.
    EOS
  end

  test do
    assert_equal "diskreap #{version}", shell_output("#{bin}/diskreap --version").strip
  end
end
