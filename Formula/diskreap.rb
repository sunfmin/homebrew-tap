class Diskreap < Formula
  # audience: agent
  # agent-when: Use when the user's disk is full, asks to clean up or free space, asks what takes space, wants a new kind of junk cleaned regularly, or mentions diskreap. Frees disk space on a Mac by Rules kept in a private gist, deleting only what is provably safe (old, unused, git-ignored, not another user's) — build output like cargo target and node_modules, test leftovers in $TMPDIR, caches, data of uninstalled apps.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.5"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.5/diskreap-0.6.5-macos-arm64.tar.gz"
    sha256 "5763a11f3ef68c6404198d21e55e30e6c82a51d6ac987ef22da8ddd7748030c1"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.5/diskreap-0.6.5-macos-x86_64.tar.gz"
    sha256 "6fc8bdd71144ff5d6d2d4d73c995822a102a1bb33221e7423576c02a5b807af8"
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
