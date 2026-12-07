class RxresumeJs < Formula
  desc "TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1"
  homepage "https://github.com/AtaCanYmc/reactive-resume-api-client-js"
  url "https://github.com/AtaCanYmc/reactive-resume-api-client-js/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "b8c10922dbe95a6f03ca54837493749240333774e7d7e335b818257c19684c7c"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "rxresume", shell_output("#{bin}/rxresume --help")
  end
end
