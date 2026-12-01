class Agentkeybox < Formula
  desc "Agent-oriented Vaultwarden client: use credentials without exposing values to agents"
  homepage "https://github.com/lengyuqu/agentkeybox"
  url "https://github.com/lengyuqu/agentkeybox/releases/download/v0.2.0/akb-macos-arm64.tar.gz"
  sha256 "dcdcc6bf0d6b731b950cb20d9205ea4973c96ec93bd0451f8f416aa213db0375"
  version "0.2.0"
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
