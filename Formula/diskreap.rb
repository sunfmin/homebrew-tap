class Diskreap < Formula
  # audience: agent
  # agent-when: Use when the user's disk is full, asks to clean up or free space, asks what takes space, wants a new kind of junk cleaned regularly, or mentions diskreap. Frees disk space on a Mac by Rules kept in a private gist, deleting only what is provably safe (old, unused, git-ignored, not another user's) — build output like cargo target and node_modules, test leftovers in $TMPDIR, caches, data of uninstalled apps.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.14"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.14/diskreap-0.6.14-macos-arm64.tar.gz"
    sha256 "5d8bb22798fba8a15af11259c9b88900c66db8d1b8becda1020502da35902b63"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.14/diskreap-0.6.14-macos-x86_64.tar.gz"
    sha256 "c2d373026b0b91c98c5cc427788518ed9d8880be74e4fef73b24e1ec53401fe7"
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
