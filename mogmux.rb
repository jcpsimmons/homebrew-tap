class Mogmux < Formula
  include Language::Python::Virtualenv

  desc "Multi-agent Zellij workspace with live task titles and floating mission control"
  homepage "https://github.com/jcpsimmons/mogmux"
  url "https://github.com/jcpsimmons/mogmux/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "e14640e816b5f993695af86e7666ff970264437eec78973b788ecd16ac96fa74"
  license all_of: ["MIT", "GPL-3.0-or-later"]

  depends_on "python@3.14"
  depends_on "zellij"

  def install
    virtualenv_install_with_resources
    generate_completions_from_executable(bin/"mog", "completion", base_name: "mog", shells: [:zsh])
  end

  test do
    assert_match "mogmux #{version}", shell_output("#{bin}/mog --version")
    assert_match "#compdef mog mogmux", shell_output("#{bin}/mog completion zsh")
    assert_match "welcome to mogmux", shell_output("#{bin}/mog splash --static --no-color")
  end
end
