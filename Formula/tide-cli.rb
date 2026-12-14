class TideCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a CLI or command-line tool in MoonBit, wants a new subcommand of one, or is deciding such a CLI's output, errors or help. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.49/tide-cli-0.1.49-macos-arm64.tar.gz"
  sha256 "4a69d81c043937af749d7667815b56e80f0d223cbbed8700580718929781bd61"
  version "0.1.49"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
