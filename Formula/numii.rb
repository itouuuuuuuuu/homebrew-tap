class Numii < Formula
  desc "Interactive wrapper for numi-cli smart calculator"
  homepage "https://github.com/itouuuuuuuuu/numii"
  url "https://github.com/itouuuuuuuuu/numii/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "cfa715e73b4de24c237d17c2f9579e8e996204163802be133082deb6c76e40a5"
  license "MIT"

  depends_on "nikolaeu/numi/numi-cli"
  depends_on :macos

  def install
    bin.install "numii"
  end

  test do
    assert_equal "5", shell_output("#{bin}/numii '2+3'").strip
  end
end
