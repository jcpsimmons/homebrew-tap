class Panemog < Formula
  include Language::Python::Virtualenv

  desc "Multi-agent Zellij workspace with live task titles and floating mission control"
  homepage "https://github.com/jcpsimmons/panemog"
  url "https://github.com/jcpsimmons/panemog/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "95107909cb12b1138d0e9d2352b2fadb9b1a4b5cf8b8a58b1c0bcea8421d04f6"
  license all_of: ["MIT", "GPL-3.0-or-later"]

  depends_on "python@3.14"
  depends_on "zellij"

  def install
    virtualenv_install_with_resources
    generate_completions_from_executable(bin/"mog", "completion", base_name: "mog", shells: [:zsh])
  end

  test do
    assert_match "panemog #{version}", shell_output("#{bin}/mog --version")
    assert_match "#compdef mog panemog", shell_output("#{bin}/mog completion zsh")
    assert_match "welcome to panemog", shell_output("#{bin}/mog splash --static --no-color")
  end
end
