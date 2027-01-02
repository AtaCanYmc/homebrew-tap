class Lumina < Formula
  include Language::Python::Virtualenv

  desc "Lithophane and Spiral Betty 3D Art Generator CLI"
  homepage "https://github.com/AtaCanYmc/lumina"
  url "https://files.pythonhosted.org/packages/fe/48/1f3f7ff1ef00558ccd8fc985ffb6d191e976ede0112d43c84dd3ae6bd7c8/lumina_tools-1.5.0.tar.gz"
  sha256 "8234ab7104701cf072c48544cc2cb041c8dd6da74852cd5cd5bf41e1d8011067"
  license "MIT"

  depends_on "numpy"
  depends_on "opencv"
  depends_on "python@3.12"

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/fd/66/434d5e79011b6858131da5fe68ec436187e4524c5448d8b070ecfa4b7088/numpy-2.6.0.tar.gz"
    sha256 "6fcc9ec1756182441386a98badcdda90f3f4146b80732bbb8dd0f46e2e5ac42f"
  end

  resource "numpy-stl" do
    url "https://files.pythonhosted.org/packages/56/61/14bd181fec28d1bc268de2a3ce179bb7bdd1ef4152637b1c4a74d048c69c/numpy_stl-4.1.4.tar.gz"
    sha256 "d3985564c49a40e1ab7f07f8f85ee8ef8bef906f762f20cef377f1cdf6895d36"
  end

  resource "opencv-python" do
    url "https://files.pythonhosted.org/packages/24/a2/97d6867da049747d3cd39ddddbe31d421eec42a2f4edadd2e20d5a84b1da/opencv_python-5.1.0.95.tar.gz"
    sha256 "3d4a901a458e9503c92610f237850cfc970c66b3f1cc94f45f2942715280ebab"
  end

  resource "python-utils" do
    url "https://files.pythonhosted.org/packages/43/6a/03b5f84bdd43127e03156c3c3938915e25730df83bb77ed75f594c4df1c5/python_utils-5.0.0.tar.gz"
    sha256 "0f1df037abb0683609242c621e9d9fcfe9dd65d96f52e4c2db473c90788a44cb"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  def install
    venv = virtualenv_create(libexec, "python@3.12", system_site_packages: true)
    venv.pip_install resources
    venv.pip_install_and_link buildpath
  end

  test do
    assert_match "Lumina", shell_output("#{bin}/lumina --help")
  end
end
