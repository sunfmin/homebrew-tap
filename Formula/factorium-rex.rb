class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.42"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.42/factorium-rex-0.1.42-macos-arm64.tar.gz"
    sha256 "8482028b588a0a8bdcb7d8a0386b376b73e59871d05b3a6d9690e65acee3c1a3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.42/factorium-rex-0.1.42-linux-arm64.tar.gz"
      sha256 "72ca59d646784652632e7ef91c4d565b2b560debd6ff8392c2943d1d6c0efbd6"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.42/factorium-rex-0.1.42-linux-x86_64.tar.gz"
      sha256 "4a359f7003b3b8a5a19c2ab3f5e487f14910314c887f1b5e334ffba3c60a945c"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
