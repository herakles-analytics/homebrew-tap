class Tokenmetry < Formula
  desc "Collect and attribute AI coding tool usage"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.3/tokenmetry-aarch64-apple-darwin.tar.gz"
  version "0.2.3"
  sha256 "028df529fa55a6f781664a7b2ef47bc3b70ab56f0dbc4063881827a8af83af56"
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
