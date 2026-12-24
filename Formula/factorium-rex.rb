class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.40"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.40/factorium-rex-0.1.40-macos-arm64.tar.gz"
    sha256 "45a19e6b47a5f6bf599b1cc7e470794614dd89ca3ecd0421bd4e90652f33b2fc"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.40/factorium-rex-0.1.40-linux-arm64.tar.gz"
      sha256 "a6adbc06e6d936dc66d211b68cdc1bbb1b407142f935b40acf78d0adbe7ff8bf"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.40/factorium-rex-0.1.40-linux-x86_64.tar.gz"
      sha256 "decadb4a55346d7faae8544b8516ac2667304251e4c5a25eb4f9b04570ad0533"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
