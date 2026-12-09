class Mogmux < Formula
  include Language::Python::Virtualenv

  desc "Multi-agent Zellij workspace with live task titles and floating mission control"
  homepage "https://github.com/jcpsimmons/mogmux"
  url "https://github.com/jcpsimmons/mogmux/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "9f8067640df0306a694a2cf9d8b6c5603a61402fb2f38fdb0001015ea1203075"
  license "MIT"

  depends_on "python@3.14"
  depends_on "zellij"

  def install
    virtualenv_install_with_resources
    generate_completions_from_executable(bin/"mog", "completion", base_name: "mog", shells: [:zsh])
  end

  test do
    assert_match "mogmux #{version}", shell_output("#{bin}/mog --version")
    assert_match "#compdef mog mogmux", shell_output("#{bin}/mog completion zsh")
  end
end
