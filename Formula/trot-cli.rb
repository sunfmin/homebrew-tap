class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.41"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.41/trot-cli-0.1.41-macos-arm64.tar.gz"
    sha256 "d9c3cb86d03f16d3ca932750278e28a43c640eda757eb70f74ea755af7b001ad"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.41/trot-cli-0.1.41-linux-arm64.tar.gz"
      sha256 "ae6bbc1729442fbafad3f3938df80c437da258e3f83f0490b4f49d65de158ab8"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.41/trot-cli-0.1.41-linux-x86_64.tar.gz"
      sha256 "e7deb78e172e284b6f425802ecc8cc5111e9dd7d927bcaebbfdb6a30df876c3b"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
