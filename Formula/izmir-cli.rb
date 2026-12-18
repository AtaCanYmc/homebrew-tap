class IzmirCli < Formula
  desc "Izmir Buyuksehir Belediyesi Acik Veri Portali CLI Araci"
  homepage "https://github.com/AtaCanYmc/izmir-open-data-js"
  url "https://registry.npmjs.org/izmir-open-data-js/-/izmir-open-data-js-2.4.0.tgz"
  sha256 "8ab87b7f26d94718a80ecb87acd56d57a8fbf53f7026b9bd37d062af1cbd1400"
  license "Apache-2.0"

  depends_on "node"

  conflicts_with "izmir-data", because: "both install an `izmir-mcp` binary"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
    bin.install_symlink "#{libexec}/bin/izmir-cli" => "izmir"
  end

  test do
    assert_match "Izmir Open Data CLI", shell_output("#{bin}/izmir-cli --help")
    assert_match "Izmir Open Data CLI", shell_output("#{bin}/izmir --help")
  end
end
