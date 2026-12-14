class Kugu < Formula
  desc "Design 1320x2868 iPhone App Store screenshots from your terminal or MCP agent"
  homepage "https://kugu.ai/developers/cli/"
  url "https://github.com/kugu-ai/kugu-cli/releases/download/v1.3.2/kuguai-cli-1.3.2.tgz"
  sha256 "b063dfe6d8c890547a179c77c907f728a6f7a78a0e21ad924b95c94895c1472b"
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
