class Diskreap < Formula
  # audience: agent
  # agent-when: Use when a Mac's disk is full, someone asks what takes space, or a new kind of junk should be cleaned regularly.
  desc "Frees disk space on a Mac by rules in a private gist, deleting only what is safe"
  homepage "https://github.com/sunfmin/diskreap"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/diskreap-v0.6.20/diskreap-0.6.20-macos-universal.tar.gz"
  sha256 "cf468ef049c4f8e4310b1cb3baeac7ea009a5c5888acfbb443e44514db3380bf"
  version "0.6.20"
  license "Apache-2.0"

  depends_on :macos
  depends_on "gh"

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
