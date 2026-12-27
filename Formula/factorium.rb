class Factorium < Formula
  # audience: agent
  # agent-when: Use when a task hands work to AI coding agents that factorium runs unattended on this machine or another host (e.g. Mac Studio), or looks after them, i.e. to file a ticket, bug or usability issue for a tracked project (开票、报使用问题), list, follow, block or answer issues on its tracker, put a repo on its list or set up its `factorium.toml`, see what its workers, landings, promotions and cuts are doing or what needs the owner, run a heavy command through its queue, or when you are its worker or its watch.
  desc "Runs coding agents unattended on one machine, from filed issue to landed change"
  homepage "https://github.com/sunfmin/factorium"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-v0.1.484/factorium-0.1.484-macos-universal.tar.gz"
  sha256 "b01b8629ad5c523d4ec9a0aad8b9483404be895ff1e25652ae14864413499328"
  version "0.1.484"

  disable! date: "2026-12-27", because: "its repository is archived"

  depends_on :macos
  on_arm do
    depends_on "sunfmin/tap/factorium-rex"
  end

  def install
    bin.install "factorium"
  end

  def caveats
    <<~EOS
      factorium starts its sessions through Rex Server (factorium-rex):
        macOS desktop: brew install --cask rex-app
        headless host: rex server install
      To use Orca instead:
        brew install sunfmin/tap/factorium-orca
        brew install --cask stablyai/orca/orca
      Engine accounts are stablehand's:
        brew install sunfmin/tap/stablehand
    EOS
  end

  test do
    assert_equal "factorium #{version}", shell_output("#{bin}/factorium --version").strip
  end
end
