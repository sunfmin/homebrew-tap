class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.34"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.34/factorium-rex-0.1.34-macos-arm64.tar.gz"
    sha256 "b45fea2186b140287c8cbea0fa1e2aa40e1707226476b7a69fd24661550d2f13"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.34/factorium-rex-0.1.34-linux-arm64.tar.gz"
      sha256 "2b62775042890e3563619c4bcbf5111d3e6bbf7036e5a51f8b1d14fd3d2616b5"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.34/factorium-rex-0.1.34-linux-x86_64.tar.gz"
      sha256 "0e85b8ed41b9596f6ccab3a9ec1a96816ee3aff5364b0487f6dd542044650e21"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
