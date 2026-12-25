class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.42"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.42/trot-cli-0.1.42-macos-arm64.tar.gz"
    sha256 "cf6e4aab7c68c601cc2a026f4aa75a23a70919a880f5eade2eeb3ac157f5d331"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.42/trot-cli-0.1.42-linux-arm64.tar.gz"
      sha256 "b36241ac671a98fb2b33f1891cb98052597186fd3362483ddfb1903f76adc176"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.42/trot-cli-0.1.42-linux-x86_64.tar.gz"
      sha256 "a63c3e4478ad0003e07e0de03d2fe334b40aae5dbb1498c7abc1367a06c2ab5c"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
