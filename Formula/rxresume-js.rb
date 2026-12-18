class RxresumeJs < Formula
  desc "TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1"
  homepage "https://github.com/AtaCanYmc/reactive-resume-api-client-js"
  url "https://github.com/AtaCanYmc/reactive-resume-api-client-js/archive/refs/tags/reactive-resume-api-client-js-v1.4.0.tar.gz"
  sha256 "eb608bf2a0f812139089483e3e180760e639321bf54622860cad5df2e51e06a6"
  license "MIT"

  depends_on "node"

  conflicts_with "rxresume", because: "both install a `rxresume` binary"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "rxresume", shell_output("#{bin}/rxresume --help")
  end
end
