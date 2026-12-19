class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.113"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.113/hoist-0.1.113-macos-universal.tar.gz"
    sha256 "655e3e171a2d014f3a108f41cb14d90056029129001bc93239c3ee0f7a922f82"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.113/hoist-0.1.113-linux-arm64.tar.gz"
      sha256 "1db04af24004658d08d354597d5bfbb93bbdc632a074d1c0e37e49744500c7ee"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.113/hoist-0.1.113-linux-x86_64.tar.gz"
      sha256 "2a2b6a6191ca7a1f1d83b22ac4b196c6ea19e336f07d1e350031f8c92d16bdef"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
