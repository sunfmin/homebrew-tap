class Diskreap < Formula
  # audience: agent
  # agent-when: Use when a Mac's disk is full, someone asks what takes space, or a new kind of junk should be cleaned regularly.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  version "0.6.19"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

  on_arm do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.19/diskreap-0.6.19-macos-arm64.tar.gz"
    sha256 "ae0068709c945ad197d58b8c42226afb4e5a6b6709f1d2138e205fa067a31d69"
  end
  on_intel do
    url "https://github.com/sunfmin/diskreap/releases/download/v0.6.19/diskreap-0.6.19-macos-x86_64.tar.gz"
    sha256 "73514ac1e76468c3646a8aa979992a4473d983df1fe1ac362573841fcaa030aa"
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
