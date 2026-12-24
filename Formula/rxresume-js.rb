class RxresumeJs < Formula
  desc "TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1"
  homepage "https://github.com/AtaCanYmc/reactive-resume-api-client-js"
  url "https://registry.npmjs.org/reactive-resume-api-client-js/-/reactive-resume-api-client-js-1.4.1.tgz"
  sha256 "c3658f1c2009261853dc081d734a7ddf269a8607a20bd88ed549c815581b31c0"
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
