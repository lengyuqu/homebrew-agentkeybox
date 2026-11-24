class Agentkeybox < Formula
  desc "Agent-oriented Vaultwarden client: use credentials without exposing values to agents"
  homepage "https://github.com/lengyuqu/agentkeybox"
  url "https://github.com/lengyuqu/agentkeybox/releases/download/v0.1.1/akb-macos-arm64.tar.gz"
  sha256 "76dadfe3235ac419b4cecc7af93759daf83e64abab08118a83b9fd3e4696ccca"
  version "0.1.1"
  license "GPL-3.0-only"

  def install
    odie "AgentKeybox prebuilt binaries are available for Apple Silicon (arm64) only." if Hardware::CPU.intel?
    # The CLI locates its keychain helper next to process.execPath.
    bin.install "akb"
    bin.install "akb-keychain"
  end

  test do
    assert_match "AgentKeybox", shell_output("#{bin}/akb --version")
  end
end
