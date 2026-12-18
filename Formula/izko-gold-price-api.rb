class IzkoGoldPriceApi < Formula
  include Language::Python::Virtualenv

  desc "Izmir Jewelers Chamber gold and currency rates CLI, REST API, and MCP server"
  homepage "https://github.com/AtaCanYmc/izko-gold-price-api"
  url "https://github.com/AtaCanYmc/izko-gold-price-api/archive/refs/tags/v0.2.0.tar.gz" # x-release-please-version
  sha256 "f495a452580659aff913e7c3636930831cd501f33dffa2c06b84758800785493"
  license "MIT"
  head "https://github.com/AtaCanYmc/izko-gold-price-api.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "node"
  depends_on "python@3.14"

  resource "blinker" do
    url "https://files.pythonhosted.org/packages/21/28/9b3f50ce0e048515135495f198351908d99540d69bfdc8c1d15b73dc55ce/blinker-1.9.0.tar.gz"
    sha256 "b4ce2265a7abece45e7cc896e98dbebe6cead56bcf805a3d23136d145f5445bf"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "flask" do
    url "https://files.pythonhosted.org/packages/26/00/35d85dcce6c57fdc871f3867d465d780f302a175ea360f62533f12b27e2b/flask-3.1.3.tar.gz"
    sha256 "0ef0e52b8a9cd932855379197dd8f94047b359ca0a78695144304cb45f87c9eb"
  end

  resource "greenlet" do
    url "https://files.pythonhosted.org/packages/3e/6e/0091f175ccd02b02bc8811bbcbcc6ac2e980be116e3b2f7a736ca322bf84/greenlet-3.5.6.tar.gz"
    sha256 "8e67c43bdfc88d5fee6db0d3e40175b362fc95fb85f0412d233b9b203c53a575"
  end

  resource "itsdangerous" do
    url "https://files.pythonhosted.org/packages/9c/cb/8ac0172223afbccb63986cc25049b154ecfb5e85932587206f42317be31d/itsdangerous-2.2.0.tar.gz"
    sha256 "e0050c0b7da1eea53ffaf149c0cfbb5c6e2e2b69c4bef22c81fa6eb73e5f6173"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz"
    sha256 "0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/38/9b/e422a865e1d5d57d0e509b4e0bf1c1a70a7f6382c29a5aa428df994c8bc8/markupsafe-3.0.4.tar.gz"
    sha256 "2e9ad7dd851bf45fab9f75cbff4cb493fee9979e8d8c7c9c3ee119022518edd6"
  end

  resource "playwright" do
    url "https://files.pythonhosted.org/packages/5c/30/826d4521a7ec7b0466d1d340ba279e2c4847303274f1caaf33d58ef34a65/playwright-1.66.0.tar.gz"
    sha256 "fcc49836e79b31e96d8b91e7bd4059d56f74e16640a146f818a10e623a1185ee"
  end

  resource "werkzeug" do
    url "https://files.pythonhosted.org/packages/a4/34/4dd12fc8bb7d61c91467ec3efe415ffa7d5456f799954b40c5bbaeae470e/werkzeug-3.1.9.tar.gz"
    sha256 "55ca7c70a75689be937aa27f8ff4b018f06ff4838fc73045560bf0f5a1291060"
  end

  def install
    venv = virtualenv_create(libexec, "python3.14")
    venv.pip_install resources
    venv.pip_install buildpath
    # The playwright sdist ships without Node.js; point its driver at Homebrew's node.
    %w[izko-gold-price-api izko-gold-price-mcp].each do |cmd|
      (bin/cmd).write_env_script libexec/"bin"/cmd, PLAYWRIGHT_NODEJS_PATH: formula_opt_bin("node")/"node"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/izko-gold-price-api --version")
    assert_match "izko.org.tr", shell_output("#{bin}/izko-gold-price-api config")
  end
end
