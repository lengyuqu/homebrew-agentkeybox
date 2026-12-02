class Agentkeybox < Formula
  desc "Agent-oriented Vaultwarden client: use credentials without exposing values to agents"
  homepage "https://github.com/lengyuqu/agentkeybox"
  url "https://github.com/lengyuqu/agentkeybox/releases/download/v0.4.2/akb-macos-arm64.tar.gz"
  sha256 "7c5465dbf722b8bfe6c2748232a082d453d924a46f9ea0024312ef1265319238"
  version "0.4.2"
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
