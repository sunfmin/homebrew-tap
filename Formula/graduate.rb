class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.107"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.107/graduate-0.1.107-macos-universal.tar.gz"
    sha256 "2bb56c7f1b8c54daa6eaab7397e3af6ba86f2ad08aebe6fc051c0c60149d8cb2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.107/graduate-0.1.107-linux-arm64.tar.gz"
      sha256 "79ac65d7b909bb4840850af10b56112f7c17bae7efdbfda3c71dd7a455a6ac90"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.107/graduate-0.1.107-linux-x86_64.tar.gz"
      sha256 "6aa554a7347a5a7bd74c4e9d01365e09d782d2de2adaee4e2851da07e8316034"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
