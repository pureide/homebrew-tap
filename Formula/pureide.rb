class Pureide < Formula
  desc "Official PureIDE Cloud Workspace native terminal & local IDE connector"
  homepage "https://pureide.com"
  url "https://github.com/pureide/homebrew-tap/releases/download/v1.2.6/pide-1.2.6.tar.gz"
  sha256 "4e936f14beaa853962d8a9bbe343168ab808817dcdcc2ebffa4a8ef78d30f444"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "pureide.mjs", "package.json"
    node_opt_bin = respond_to?(:formula_opt_bin) ? formula_opt_bin("node") : (HOMEBREW_PREFIX/"opt/node/bin")
    (buildpath/"pide").write <<~EOS
      #!/bin/sh
      exec "#{node_opt_bin}/node" "#{libexec}/pureide.mjs" "$@"
    EOS
    chmod 0755, buildpath/"pide"
    bin.install "pide"
    bin.install_symlink "pide" => "pureide"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pide --version").strip
    assert_equal version.to_s, shell_output("#{bin}/pureide --version").strip
  end
end
