class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/kugu-ai/kugu-cli/releases/download/v1.3.1/kuguai-cli-1.3.1.tgz"
  sha256 "898574f002776e91374b033b085eb9cd5ce9c530afe8ec9d59539531c6f8aede"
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
