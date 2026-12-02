class Agentkeybox < Formula
  desc "Agent-oriented Vaultwarden client: use credentials without exposing values to agents"
  homepage "https://github.com/lengyuqu/agentkeybox"
  url "https://github.com/lengyuqu/agentkeybox/releases/download/v0.4.3/akb-macos-arm64.tar.gz"
  sha256 "cc2b18083cd6503e520684bb2a0f4944feb50ebce15f0698b46afedac7091105"
  version "0.4.3"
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
