class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.36"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.36/factorium-rex-0.1.36-macos-arm64.tar.gz"
    sha256 "616d77edc38fb1a78e4becdbb9226adadbd783fc79877753250f08b8969c76ee"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.36/factorium-rex-0.1.36-linux-arm64.tar.gz"
      sha256 "7260f20948230a1e2c7c9a4bec2092b1aae750d4fa5b947713a61c572f6e84c5"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.36/factorium-rex-0.1.36-linux-x86_64.tar.gz"
      sha256 "a8d4905a19e7a35487ec5cf4b5ad5750a9c193675bbd3aa90426bbe652ee7e0e"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
