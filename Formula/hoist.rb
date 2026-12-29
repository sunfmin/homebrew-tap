class Hoist < Formula
  # audience: agent
  # agent-when: Use when deploying a service to cloud VMs: a release, migration, rollback or its logs, or a change to its hoist.toml.
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.126"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.126/hoist-0.1.126-macos-universal.tar.gz"
    sha256 "393851e6377c9fca710ce235df85bbd59f09313bf8c09c66603e46d3652e4ff1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/hoist/releases/download/v0.1.126/hoist-0.1.126-linux-arm64.tar.gz"
      sha256 "97ce3c8c38d0e5041de7136f00c1f86c3c09d2967b22b695c8e51609267a81b6"
    end
    on_intel do
      url "https://github.com/sunfmin/hoist/releases/download/v0.1.126/hoist-0.1.126-linux-x86_64.tar.gz"
      sha256 "c04591e7b00135a76579c2f59d8943497f33eb8cb721d4857fcf6d06974650e5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
