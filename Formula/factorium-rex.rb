class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.37"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.37/factorium-rex-0.1.37-macos-arm64.tar.gz"
    sha256 "14381ddab578ebf7254cb9a135ccc67d0ab8659396644e3636b7ccd45f6c3de7"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.37/factorium-rex-0.1.37-linux-arm64.tar.gz"
      sha256 "0f220351ae93328fccf93169eda2930912da5fe5ac0b5f23b20c809cd0ea50b3"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.37/factorium-rex-0.1.37-linux-x86_64.tar.gz"
      sha256 "3237bb20493765062a03cac35ae63524c4d6ffa11798af66982b8a5d9594c1f2"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
