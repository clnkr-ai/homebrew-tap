class Clnkr < Formula
  desc "Minimal coding agent CLI"
  homepage "https://github.com/clnkr-ai/clnkr"
  url "https://github.com/clnkr-ai/clnkr/archive/refs/tags/0.3.18.tar.gz"
  sha256 "ec1e2e32efc2d0dc7010598566b023f6292085429e79f48ca235a4f30b4fcf08"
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
