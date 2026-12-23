class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.40"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.40/trot-cli-0.1.40-macos-arm64.tar.gz"
    sha256 "7bc168a3a533554641100d414b5818fd0ae691faf1527f0bb349562ee10c1169"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.40/trot-cli-0.1.40-linux-arm64.tar.gz"
      sha256 "976fc8882103152a218fbbd686b7ff0c0b7766e845de39252b6b74adb1912641"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.40/trot-cli-0.1.40-linux-x86_64.tar.gz"
      sha256 "cffc0069c21b4bf731bb08215e57f0391dce48eab2b139394f71d45bb582ce1c"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
