class ProofTerm < Formula
  desc "PDF reader for LaTeX in the terminal, with SyncTeX both ways"
  homepage "https://github.com/kano5266/proof-term"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/kano5266/proof-term/releases/download/v0.1/proof-term-0.1-aarch64-apple-darwin.tar.gz"
    sha256 "cf437db91cebf05c3ebe390fa035a407ebf19916606dc083c3df85f18b54a1cc"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/kano5266/proof-term/releases/download/v0.1/proof-term-0.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7f2da84dfc99db9c7564d45fa60bac38a8ccb32c8d069da4f034f6b4fc8ad718"
  end

  def install
    bin.install "proof-term"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/proof-term --version")
  end
end
