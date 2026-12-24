class IzmirCli < Formula
  desc "Izmir Buyuksehir Belediyesi Acik Veri Portali CLI Araci"
  homepage "https://github.com/AtaCanYmc/izmir-open-data-js"
  url "https://registry.npmjs.org/izmir-open-data-js/-/izmir-open-data-js-2.6.0.tgz"
  sha256 "d3c1d2055a16e34fce3b0cb4b77a3823c8010273aa886e786e00c2b8d14e0c43"
  license "Apache-2.0"

  depends_on "node"

  conflicts_with "izmir-data", because: "both install an `izmir-mcp` binary"

  def install
    system "npm", "install", *std_npm_args
    # The entry points do nothing when started through a symlink, because they
    # compare argv[1] with their own path. Wrap the real files instead.
    dist = libexec/"lib/node_modules/izmir-open-data-js/dist"
    env = { PATH: "#{formula_opt_bin("node")}:$PATH" }
    (bin/"izmir-cli").write_env_script dist/"cli/index.js", env
    (bin/"izmir-mcp").write_env_script dist/"mcp/index.js", env
    bin.install_symlink "izmir-cli" => "izmir"
  end

  test do
    assert_match "Izmir Open Data CLI", shell_output("#{bin}/izmir-cli --help")
    assert_match "Izmir Open Data CLI", shell_output("#{bin}/izmir --help")

    json = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"brew","version":"1.0"}}}
    JSON
    assert_match "serverInfo", pipe_output(bin/"izmir-mcp", json, 0)
  end
end
