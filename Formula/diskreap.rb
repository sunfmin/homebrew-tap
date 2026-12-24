class Diskreap < Formula
  # audience: agent
  # agent-when: Use when the user's disk is full, asks to clean up or free space, asks what takes space, wants a new kind of junk cleaned regularly, or mentions diskreap. Frees disk space on a Mac by Rules kept in a private gist, deleting only what is provably safe (old, unused, git-ignored, not another user's) — build output like cargo target and node_modules, test leftovers in $TMPDIR, caches, data of uninstalled apps.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.18"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.18/diskreap-0.6.18-macos-arm64.tar.gz"
    sha256 "e94d4c845f31d8cdb9382235c0110087622daff2d62e6d4df6a1add715ff1e7c"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.18/diskreap-0.6.18-macos-x86_64.tar.gz"
    sha256 "6a749e86bbfba95a3c27ee4d0db8430d6ae40f4db0a406a594761143cf74c518"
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
