class Tokenmetry < Formula
  desc "Collect and attribute AI coding tool usage"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.0/tokenmetry-aarch64-apple-darwin.tar.gz"
  version "0.2.0"
  sha256 "a3be880eb3ead380d64bdc9c64b425ade1c4a9a2adfdfd2b0f60c03ac6fe0733"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tokenmetry"
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.md", "third-party-licenses", "README.md"
    pkgshare.install "agent.example.toml"
  end

  test do
    assert_equal "tokenmetry #{version}", shell_output("#{bin}/tokenmetry --version").strip
  end
end
