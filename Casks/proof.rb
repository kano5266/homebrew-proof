cask "proof" do
  version "0.1"
  sha256 "48a29c65a67b1fe7afb4214dc07fa1b9c97829aef650a09ed52e92abb623bbc0"

  url "https://github.com/kano5266/proof/releases/download/v#{version}/Proof.zip"
  name "Proof"
  desc "PDF reader for LaTeX, with SyncTeX both ways"
  homepage "https://github.com/kano5266/proof"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Proof.app"

  zap trash: [
    "~/Library/Application Support/io.github.kano5266.proof",
    "~/Library/Preferences/io.github.kano5266.proof.plist",
  ]
end
