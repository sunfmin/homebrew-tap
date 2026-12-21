class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.39"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.39/trot-cli-0.1.39-macos-arm64.tar.gz"
    sha256 "5f8b7bf292d256e7279f20f077e543a9dcd0b10606d21bb34bc38d3f388e76bc"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.39/trot-cli-0.1.39-linux-arm64.tar.gz"
      sha256 "28841f1ae981863b4191233bd016d4e239147b689baa6954dc9c5149d81fbf40"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.39/trot-cli-0.1.39-linux-x86_64.tar.gz"
      sha256 "27c833aaa7b6db4840a1f423244e731c9fb021a2b18638ac960bf12f5fec3e91"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
