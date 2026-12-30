class TokenmetryServer < Formula
  desc "Self-hosted AI usage ledger and reporting API"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.3/tokenmetry-server-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "1b7ac640ab528f33a1752dd691ec26d1f080bd5dfd7a48489d1664b277f23d11"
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
