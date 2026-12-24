class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when a task on a host whose factorium backend is Rex needs a separate or fresh git worktree (a scratch tree to run or time a gate in, a baseline to compare against, a clean checkout to try a change in), or must list or remove one, instead of `git worktree add` or `git clone`; or when inspecting or troubleshooting the Rex worktrees and terminals factorium's workers run in.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  version "0.1.39"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.39/factorium-rex-0.1.39-macos-arm64.tar.gz"
    sha256 "c9fd8be354ccb5727a8cc4beb99fdb4ded4c4b9eaedb3f084af9a7ff0c359641"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.39/factorium-rex-0.1.39-linux-arm64.tar.gz"
      sha256 "db4f01ff3aa8344c1c1a09f25c9e42235da8ac2f86d47afd2ec2c73425ba916e"
    end
    on_intel do
      url "https://github.com/sunfmin/factorium-rex/releases/download/v0.1.39/factorium-rex-0.1.39-linux-x86_64.tar.gz"
      sha256 "4f63222f234a53e009700bc881a22238cdf29f4980c8e5a9554f930421f88ec1"
    end
  end

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
