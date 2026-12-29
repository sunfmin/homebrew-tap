class Greenlight < Formula
  # audience: agent
  # agent-when: Use when a heavy build or test suite needs to wait for room on a shared machine or for a resource such as a device or license.
  desc "Queues heavy commands until the machine and shared resources have room"
  homepage "https://github.com/sunfmin/greenlight"
  version "0.1.2"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/greenlight-v0.1.2/greenlight-0.1.2-macos-arm64.tar.gz"
    sha256 "cce3730699f41cc58d593899e15791ecd57d174ef9bb0134e07b451583504184"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.2/greenlight-0.1.2-linux-arm64.tar.gz"
      sha256 "384808d353d7a25fb681e68e7f580df051cf9b5c0b639d563106d004fc2e4f3f"
    end
    on_intel do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.2/greenlight-0.1.2-linux-x86_64.tar.gz"
      sha256 "53ba9464cde42d1766c3ae46ac497bd789165cdf2274ee78f5dfc26e2e2998dc"
    end
  end

  def install
    bin.install "greenlight"
  end

  test do
    assert_equal "greenlight #{version}", shell_output("#{bin}/greenlight --version").strip
  end
end
