class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.35"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.35/factorium-rex-0.1.35-macos-arm64.tar.gz"
    sha256 "52676f6a08752ebf681dd60f49ad71dd86cb05d6554dab396946fadb68d936c9"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.35/factorium-rex-0.1.35-linux-arm64.tar.gz"
      sha256 "9dfeb1cf8dee33799661aed58ac4e8a9ff166bb28d5077a31ebc930c6dfe1f89"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.35/factorium-rex-0.1.35-linux-x86_64.tar.gz"
      sha256 "45d58dce7f8f681762a817d3be4106681ab92a97ae82325c0e12b8291ecee99f"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
