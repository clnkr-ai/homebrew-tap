class Clnkr < Formula
  desc "Minimal coding agent CLI"
  homepage "https://github.com/clnkr-ai/clnkr"
  url "https://github.com/clnkr-ai/clnkr/archive/refs/tags/0.3.19.tar.gz"
  sha256 "e6d82d22965ab484f31f98147434075017aa2a4f4069fc18c5776c87557e56d4"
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
