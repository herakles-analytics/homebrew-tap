class Tokenmetry < Formula
  desc "Collect and attribute AI coding tool usage"
  homepage "https://tokenmetry.eu/"
  url "https://github.com/herakles-analytics/tokenmetry/releases/download/tokenmetry-v0.2.2/tokenmetry-aarch64-apple-darwin.tar.gz"
  version "0.2.2"
  sha256 "25d90eea57ff3d175338d21e6c8ed4e3099e8c50b68827acc2168c53b533d56a"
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
