class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.38"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.38/trot-cli-0.1.38-macos-arm64.tar.gz"
    sha256 "574709c7c421a69c8985a40abbeb59649525ba06628ce36634d9cfe7451c48f7"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.38/trot-cli-0.1.38-linux-arm64.tar.gz"
      sha256 "61353bbf8ee96f6c1faf9413de6ae1bf3d22412c5775a30e37a98885fe033a3d"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.38/trot-cli-0.1.38-linux-x86_64.tar.gz"
      sha256 "2b0ac2d7173aab38f4e4417b45b705c3c607bdcdb47df2bb5201ae70949ec5c9"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
