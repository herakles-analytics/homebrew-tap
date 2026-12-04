class TokenmetryServer < Formula
  desc "Self-hosted AI usage ledger and reporting API"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.0/tokenmetry-server-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "d47cc1d62fc0ebd20cbebbc1e9b9900b54545ff157d64570cacb6a7c5115852a"
  license "AGPL-3.0-only"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tokenmetry-server"
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.md", "third-party-licenses", "README.md"
  end

  test do
    assert_equal "tokenmetry-server #{version}", shell_output("#{bin}/tokenmetry-server --version").strip
  end
end
