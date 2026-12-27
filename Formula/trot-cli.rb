class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  version "0.1.44"

  disable! date: "2026-12-27", because: "its repository is archived"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.44/trot-cli-0.1.44-macos-arm64.tar.gz"
    sha256 "f2c40fefcbacfe97fd04736dc037bdb432aa84e30efcf7598dcafead73b3bb88"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.44/trot-cli-0.1.44-linux-arm64.tar.gz"
      sha256 "878255e9d0dee5af622ba73d497c14a044e3383772cb8f16c6df1a2dfb73ae98"
    end
    on_intel do
      url "https://github.com/sunfmin/trot-cli/releases/download/v0.1.44/trot-cli-0.1.44-linux-x86_64.tar.gz"
      sha256 "7038c8d3829f92882307853980bff63858a27b7f9c69cf1c11b7243403fa1aee"
    end
  end

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
