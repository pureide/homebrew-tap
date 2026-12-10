class Pide < Formula
  desc "Official PureIDE Cloud Workspace native terminal & local IDE connector"
  homepage "https://pureide.com"
  url "https://github.com/pureide/homebrew-tap/releases/download/v1.1.0/pide-1.1.0.tar.gz"
  sha256 "709e82be1d4b9367e0681535b827f599791444e0bc9d663a709b16d19a684df6"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "pureide.mjs", "package.json"
    (buildpath/"pide").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/pureide.mjs" "$@"
    EOS
    chmod 0755, buildpath/"pide"
    bin.install "pide"
    bin.install_symlink "pide" => "pureide"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pide --version").strip
  end
end
