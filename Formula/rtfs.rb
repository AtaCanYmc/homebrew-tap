class Rtfs < Formula
  include Language::Python::Virtualenv

  desc "Multi-Source Movie & TV Script CLI, Python SDK, and FastMCP Server"
  homepage "https://github.com/AtaCanYmc/rtfs"
  url "https://github.com/AtaCanYmc/rtfs/archive/refs/tags/v0.1.16.tar.gz" # x-release-please-version
  sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  license "AGPL-3.0-or-later"
  head "https://github.com/AtaCanYmc/rtfs.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "rust" => :build
  depends_on "cryptography"
  depends_on "libyaml"
  depends_on "pillow"
  depends_on "pydantic"
  depends_on "pymupdf"
  depends_on "python@3.15"

  pypi_packages package_name:     "pyrtfs[api,mcp,ocr,redis,tui]",
                exclude_packages: %w[cffi cryptography pillow pycparser pydantic pymupdf]

  resource "annotated-doc" do
    url "https://files.pythonhosted.org/packages/0b/7d/bdbf3062e5dae31da8b3de1e3269110beb93d268df4a7f6d22b167c6cee0/annotated_doc-0.0.7.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "diskcache" do
    url "https://files.pythonhosted.org/packages/1b/6b/06b84518f61ca6f965c2b68c46d2b2ee90121eff18f101d8a3f59c94d4a3/diskcache-5.6.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "fastapi" do
    url "https://files.pythonhosted.org/packages/35/69/8da061244fcd8caf452c6e1ad5e42694657ae6f6ea1788403e64d624848f/fastapi-0.168.2.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "httpx-sse" do
    url "https://files.pythonhosted.org/packages/0f/4c/751061ffa58615a32c31b2d82e8482be8dd4a89154f003147acee90f2be9/httpx_sse-0.4.3.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "linkify-it-py" do
    url "https://files.pythonhosted.org/packages/3a/21/aeafa270264c3669b0b65014e56c23780b8c00f038af8db5f8a4ce0ac185/linkify_it_py-2.2.2.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/38/9b/e422a865e1d5d57d0e509b4e0bf1c1a70a7f6382c29a5aa428df994c8bc8/markupsafe-3.0.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "mcp" do
    url "https://files.pythonhosted.org/packages/ba/93/0142dc84a666daf8ad51a34268f34c12fd6fda4f3810c4be2504eecc8212/mcp-1.30.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "mdit-py-plugins" do
    url "https://files.pythonhosted.org/packages/29/89/fdbd5e6b47375564709eacb00d1c546e5f707d2a4e834e40ba8e7f77460d/mdit_py_plugins-0.8.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/ce/34/4c10355ecd42186c1b6585ec1bb8515e7ea2b62aa271664feb60f723e9e1/opentelemetry_api-1.46.2.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/a2/2d/ee27732f2e2f29a14cbeaebfb5ffd4cd35e1d4336116dfc868c66b8868e6/platformdirs-4.15.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "pydantic-settings" do
    url "https://files.pythonhosted.org/packages/5b/4f/bc9ffaa137ad0f0b0391632531e089cb0a6cfc879d7ef3185cfc00af60ab/pydantic_settings-2.16.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "pyjwt" do
    url "https://files.pythonhosted.org/packages/43/ea/5194e52748b0da83d71e082d75496eaec6e58f419f5e184786ded517e6a9/pyjwt-2.15.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "pytesseract" do
    url "https://files.pythonhosted.org/packages/9f/a6/7d679b83c285974a7cb94d739b461fa7e7a9b17a3abfd7bf6cbc5c2394b0/pytesseract-0.3.13.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "python-dotenv" do
    url "https://files.pythonhosted.org/packages/74/26/2fbeedb218a787a5eea551c7532cac4e009f83d689dd2faa0d0353473f86/python_dotenv-1.2.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/a1/e5/e7515a770824d83f30ac7cc805b22dc9b9967d3e79b24c37c4beb1184f68/python_multipart-0.0.36.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "rapidfuzz" do
    url "https://files.pythonhosted.org/packages/52/67/199193b7973df82dae9a6c81c8ad9267b36db3f0e0eeb6c0d66880c2e210/rapidfuzz-4.0.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "redis" do
    url "https://files.pythonhosted.org/packages/82/98/b959e0b1c336b3057d1e7b647dc4a11915be1b52314ee00ca85bde731f33/redis-8.2.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/42/68/3bd46b8a5e01d3c2ebdf9c5e9497912e3fe0cde02bac21a7130ca866e403/rpds_py-2026.9.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "selectolax" do
    url "https://files.pythonhosted.org/packages/3a/24/1a8b1b1a7cc8734b626327badccb4fd0f6c745a8cfd1b625923b5f07dd84/selectolax-1.0.2.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "shellingham" do
    url "https://files.pythonhosted.org/packages/58/15/8b3609fd3830ef7b27b655beb4b4e9c62313a4e8da8c676e142cc210d58e/shellingham-1.5.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/e5/74/65d52700401033bd2a0f230f92d909c66e08057a8adbe910acf5ad77bce0/sse_starlette-4.0.1.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/48/bb/3d8757f21e9a53d9035c9eb039a777047139a16bfdbedfc7a58241c3d914/starlette-1.10.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "textual" do
    url "https://files.pythonhosted.org/packages/00/21/39a76b01bd5eea82a04baaca7580e105d8c59450df03998345bb2cfb307b/textual-8.2.8.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "typer" do
    url "https://files.pythonhosted.org/packages/5f/3a/745090a9aa5928b932e875fb706eda9f957f9455d60c114400e9a23fbc02/typer-0.29.4.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/2c/8f/89bff6f7703a2663a234374ee3ae9ec6b99815cb4cfbec2b9f78f781b749/uvicorn-0.58.0.tar.gz"
    sha256 "55d943b44686e15b8d5987612d7c45517f7ce00b22dab5eb0e6ffc1fb6883b86"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "Multi-Source Movie & TV Script CLI", shell_output("#{bin}/rtfs --help")
    assert_match "Start the FastMCP server", shell_output("#{bin}/rtfs mcp --help")
  end
end
