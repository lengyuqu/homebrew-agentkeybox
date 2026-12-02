class Agentkeybox < Formula
  desc "Agent-oriented Vaultwarden client: use credentials without exposing values to agents"
  homepage "https://github.com/lengyuqu/agentkeybox"
  url "https://github.com/lengyuqu/agentkeybox/releases/download/v0.4.1/akb-macos-arm64.tar.gz"
  sha256 "61d7bb1c8780ff7ea5225b841f280ca173d20e70fbd3bc5cdfb79ab4784d2ed0"
  version "0.4.1"
  license "GPL-3.0-only"

  def install
    odie "AgentKeybox prebuilt binaries are available for Apple Silicon (arm64) only." if Hardware::CPU.intel?
    # The CLI locates its keychain helper next to process.execPath.
    bin.install "akb"
    bin.install "akb-keychain"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/akb --version").split.first
  end
end
