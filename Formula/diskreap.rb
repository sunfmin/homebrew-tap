class Diskreap < Formula
  # audience: agent
  # agent-when: Use when the user's disk is full, asks to clean up or free space, asks what takes space, wants a new kind of junk cleaned regularly, or mentions diskreap. Frees disk space on a Mac by Rules kept in a private gist, deleting only what is provably safe (old, unused, git-ignored, not another user's) — build output like cargo target and node_modules, test leftovers in $TMPDIR, caches, data of uninstalled apps.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.17"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.17/diskreap-0.6.17-macos-arm64.tar.gz"
    sha256 "8f203faf2ec97d624ab6e8191bb4e90b2db0268b98bda9ee0056e977156bbdfd"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.17/diskreap-0.6.17-macos-x86_64.tar.gz"
    sha256 "acf4dd28d50faa31a4eae5d38ae4b6d63f4c0c666ff3664beb8e682c792219ac"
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
