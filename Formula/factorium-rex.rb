class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.33"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.33/factorium-rex-0.1.33-macos-arm64.tar.gz"
    sha256 "90ced56899f649a3d4bfb3e689c4700a3dc8b8b74c995bb8bc6925c0b2c0e665"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.33/factorium-rex-0.1.33-linux-arm64.tar.gz"
      sha256 "f1c3307d33d25bcc802a7bfba9edd3e32afc5420895ffd538ff4f235f70a6c41"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.33/factorium-rex-0.1.33-linux-x86_64.tar.gz"
      sha256 "b89802c414a0798dd95620f0fb270c61dc55671c250b782066293466881b9493"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
