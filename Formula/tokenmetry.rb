class Tokenmetry < Formula
  desc "Collect and attribute AI coding tool usage"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.1/tokenmetry-aarch64-apple-darwin.tar.gz"
  version "0.2.1"
  sha256 "e73ef392003318cae1282c569008f9bd1e77838762d6dd8d1e3ce0c36aa09df6"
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
