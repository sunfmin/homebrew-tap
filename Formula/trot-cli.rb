class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.43"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.43/trot-cli-0.1.43-macos-arm64.tar.gz"
    sha256 "4630ddfc731e01783ce105e2b9d5aa6e6c2edebe20e5a44c0848b5ed3cf9214d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.43/trot-cli-0.1.43-linux-arm64.tar.gz"
      sha256 "21da2b188d7312ece38492c4a3a9d53d3f0256a57cd84ae8c70a9a1d4d5a05a8"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.43/trot-cli-0.1.43-linux-x86_64.tar.gz"
      sha256 "72ed73529cfa18d8144126d4ead5dc49049f33618a965008083b0133f3da526a"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
