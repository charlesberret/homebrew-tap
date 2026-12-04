class Cowbell < Formula
  include Language::Python::Virtualenv

  desc "Pick an agent for this directory: running, resume, or new"
  homepage "https://pypi.org/project/cowbell/"
  url "https://files.pythonhosted.org/packages/44/d0/f068f5f67b9c1f1bc37ccc41c3980485cf54de1b09c23c383e70935bb4d0/cowbell-0.3.1.tar.gz"
  sha256 "598b046020eff3084eee91dea5038276f923fdd6d586e45caa0dafce4a5ee55a"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
    pkgshare.install_symlink libexec/"share/cowbell/harnesses.toml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cowbell --version")
    assert_match "cowbell", shell_output("#{bin}/cowbell --help")
    assert_path_exists libexec/"share/cowbell/harnesses.toml"
  end
end
