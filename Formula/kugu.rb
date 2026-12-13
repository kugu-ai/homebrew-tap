class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/musakurel/kugu-cli/releases/download/v1.3.0/kuguai-cli-1.3.0.tgz"
  sha256 "fb527646be6c66cd8668c3a18e74599d083124d64dcb8b49f3c4516ba0efcee8"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kugu --version")
    assert_match "291", shell_output("#{bin}/kugu estimate --num-images 3 --json")
  end
end
