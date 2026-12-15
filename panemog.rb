class Panemog < Formula
  include Language::Python::Virtualenv

  desc "Multi-agent Zellij workspace with live task titles and floating mission control"
  homepage "https://github.com/jcpsimmons/panemog"
  url "https://github.com/jcpsimmons/panemog/archive/refs/tags/v0.8.1.tar.gz"
  sha256 "39999b9cd7c45bcf93475cacf87d2f1523a1d47a9127b92b5471579aa2326c11"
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
