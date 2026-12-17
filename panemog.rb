class Panemog < Formula
  include Language::Python::Virtualenv

  desc "Multi-agent Zellij workspace with live task titles and floating mission control"
  homepage "https://github.com/jcpsimmons/panemog"
  url "https://github.com/jcpsimmons/panemog/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "da8e937ddb67397c58c3fae937a980ffe47920e533344677f2832149e044ad18"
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
