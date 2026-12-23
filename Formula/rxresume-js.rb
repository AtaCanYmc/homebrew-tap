class RxresumeJs < Formula
  desc "TypeScript SDK, CLI, and MCP server for Reactive Resume v6.1.1"
  homepage "https://github.com/AtaCanYmc/reactive-resume-api-client-js"
  url "https://registry.npmjs.org/reactive-resume-api-client-js/-/reactive-resume-api-client-js-1.4.0.tgz"
  sha256 "7fcdedf9edd84bfaa8394cdea8010657fca226ae4e7211ca9ff24a215790b613"
  license "MIT"

  depends_on "node"

  conflicts_with "rxresume", because: "both install a `rxresume` binary"

  def install
    system "npm", "install", *std_npm_args
    # The entry point does nothing when started through a symlink, because it
    # checks that argv[1] ends in "cli/index.js". Wrap the real file instead.
    cli = libexec/"lib/node_modules/reactive-resume-api-client-js/dist/cli/index.js"
    (bin/"rxresume").write_env_script cli, PATH: "#{formula_opt_bin("node")}:$PATH"
  end

  test do
    assert_match "rxresume", shell_output("#{bin}/rxresume --help")
  end
end
