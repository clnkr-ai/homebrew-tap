class Clnkr < Formula
  desc "Minimal coding agent CLI"
  homepage "https://github.com/clnkr-ai/clnkr"
  url "https://github.com/clnkr-ai/clnkr/archive/refs/tags/0.3.20.tar.gz"
  sha256 "9fa017d0c99883fdf5e21d447c7b71aa182ce448f31594ed05f7039fa75065b5"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "make", "build", "VERSION=#{version}"
    bin.install "clnkr"
    bin.install "clnkrd"
    bin.install_symlink "clnkr" => "clnk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clnkr --version")
    assert_match version.to_s, shell_output("#{bin}/clnkrd --version")
  end
end
