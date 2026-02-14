class Pdi < Formula
  desc "Passive documentation indexing for AI coding assistants"
  homepage "https://github.com/syx-labs/passive-docs-index"
  license "MIT"
  version "0.0.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/syx-labs/passive-docs-index/releases/download/v#{version}/pdi-darwin-arm64"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/syx-labs/passive-docs-index/releases/download/v#{version}/pdi-darwin-x64"
      sha256 "PLACEHOLDER"
    end
  elsif OS.linux?
    url "https://github.com/syx-labs/passive-docs-index/releases/download/v#{version}/pdi-linux-x64"
    sha256 "PLACEHOLDER"
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "pdi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdi --version")
  end
end
