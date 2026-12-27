class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.44"

  disable! date: "2026-12-27", because: "its repository is archived"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.44/factorium-rex-0.1.44-macos-arm64.tar.gz"
    sha256 "0aebc03586111fb9d2ac901d38644944259f83a2d09e33cca32d1a5685eaee9f"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.44/factorium-rex-0.1.44-linux-arm64.tar.gz"
      sha256 "8a21e3a77f01233d1b0aa81d697150e764b597461e7430bd6d0558d0fd7a8fde"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.44/factorium-rex-0.1.44-linux-x86_64.tar.gz"
      sha256 "db1cac2b6ca03a01aa115f7e08e0c17ec9743f62edbda621a9f1c64c017d0496"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
