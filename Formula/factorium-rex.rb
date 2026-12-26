class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.43"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.43/factorium-rex-0.1.43-macos-arm64.tar.gz"
    sha256 "ccde3033922b2bf14f9d0a04a4bed8887b42adedc6134dea51cf4c18049e36f8"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.43/factorium-rex-0.1.43-linux-arm64.tar.gz"
      sha256 "731f4efc1362c146dd287a2b59cc891c016efcef04454fdaafbcc9b5512cdc31"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.43/factorium-rex-0.1.43-linux-x86_64.tar.gz"
      sha256 "bd38fd351984dbc55665860586d13aa942f3a8ca0bbaf59be285a3f7fd600f57"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
