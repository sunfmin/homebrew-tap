class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.38"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.38/factorium-rex-0.1.38-macos-arm64.tar.gz"
    sha256 "10630564ffbc8a06ed623ae5887d77c00c9c28311d42bdb569e0ebb35a8ced2c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.38/factorium-rex-0.1.38-linux-arm64.tar.gz"
      sha256 "7a582be03832fcf4dc3f42382d9aaaeaa965dbddaea15c3e121860ab2eb54570"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.38/factorium-rex-0.1.38-linux-x86_64.tar.gz"
      sha256 "749ad52dabb385077132f8a1e68398a1cf38ce195fdac924479de870c6573d7f"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
