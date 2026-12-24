class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.72"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.72/moontractor-0.1.72-macos-arm64.tar.gz"
    sha256 "ed663e285771ec1dfad6a30e8c671b2e374e4914397470305d56105e122f7198"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.72/moontractor-0.1.72-linux-arm64.tar.gz"
      sha256 "80c5fa6cbed0c1e68c6d4b8d99aac149e0f2b5f93157db39f61e8a47b446f8e5"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.72/moontractor-0.1.72-linux-x86_64.tar.gz"
      sha256 "3fcf77a196b1f6202a216b22a18de5eda396513fb31bfe9b20968d837374441e"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
