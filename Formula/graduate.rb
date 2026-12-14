class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.94"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.94/graduate-0.1.94-macos-universal.tar.gz"
    sha256 "e694ae6c5cd723586ac9b93cead0c34a5128054a40985244e2261b507a9e1ebd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.94/graduate-0.1.94-linux-arm64.tar.gz"
      sha256 "2445dad9db715627b5742b5ebd8f51890b415aacb329ba000b9b14d5e23ced93"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.94/graduate-0.1.94-linux-x86_64.tar.gz"
      sha256 "b76d36cebe0f9eeda3144bb543189e25b4b1a9213ce2bb6236490b1d5a92897b"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
