class Greenlight < Formula
  # audience: agent
  # agent-when: Use when a heavy build or test suite needs to wait for room on a shared machine or for a resource such as a device or license.
  desc "Queues heavy commands until the machine and shared resources have room"
  homepage "https://github.com/sunfmin/greenlight"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/greenlight-v0.1.0/greenlight-0.1.0-macos-arm64.tar.gz"
    sha256 "6b9a0ca50b8b39e19a7bc8d9be7096ad3e6d8876a21600abfb36e99fa650f6ae"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.0/greenlight-0.1.0-linux-arm64.tar.gz"
      sha256 "edc650e850b61ebb31de9968a74c7641e7219960aef030a24d9fd63927ed2256"
    end
    on_intel do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.0/greenlight-0.1.0-linux-x86_64.tar.gz"
      sha256 "2c8018ab9065da91c9b51d901214dbee2aac405b6f90899e7e8e9bc5536aeff2"
    end
  end

  def install
    bin.install "greenlight"
  end

  test do
    assert_equal "greenlight #{version}", shell_output("#{bin}/greenlight --version").strip
  end
end
