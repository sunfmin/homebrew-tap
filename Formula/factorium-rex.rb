class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.41"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.41/factorium-rex-0.1.41-macos-arm64.tar.gz"
    sha256 "02c78a5666670fb254b78a345fe1715614794b51b497cb07d85759618658aed9"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.41/factorium-rex-0.1.41-linux-arm64.tar.gz"
      sha256 "2a3f033dd83547c8a1228cd26e9213fe768d1b14828edccccb37d0573d1d790f"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.41/factorium-rex-0.1.41-linux-x86_64.tar.gz"
      sha256 "2f2ca9963ea5887a64588be5f87fc6e64f319ba95101577cfe4ac8245e994ff2"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
