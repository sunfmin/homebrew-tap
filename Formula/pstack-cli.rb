class PstackCli < Formula
  # audience: agent
  # agent-when: Use when asked what was decided or done before, to log decisions, compare benchmark runs, score evals or slop-check prose.
  desc "Runs pstack's skills as steps: transcript recall, decision logs, eval scoring"
  homepage "https://github.com/sunfmin/pstack-cli"
  version "0.1.20"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.20/pstack-cli-0.1.20-macos-arm64.tar.gz"
    sha256 "51ad80f88be5d98853fda078a8bf9694df724d0ca5d15f152d242669914ca277"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.20/pstack-cli-0.1.20-linux-arm64.tar.gz"
      sha256 "9f03bc58786da71a90eba769bf9144f69e6d0aa1ad94cb9bd1493c54c2da2a52"
    end
    on_intel do
      url "https://github.com/sunfmin/pstack-cli/releases/download/v0.1.20/pstack-cli-0.1.20-linux-x86_64.tar.gz"
      sha256 "325fe31f17fd8db35963cdd7fa2ce3ab4594abd97ad8721340131d53187b6776"
    end
  end

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
