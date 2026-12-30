# typed: false
# frozen_string_literal: true

class Iris < Formula
  desc "Compiled systems, AI/ML, and UI programming language (compiler, LSP, DAP, REPL)"
  homepage "https://github.com/Eclipse-Softworks/IRIS"
  version "1.1.0-rc7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc7/iris-v1.1.0-rc7-aarch64-apple-darwin.tar.gz"
      sha256 "f4fe367132a87fed2ddd546099dc847ae2111e69c88e57e9c745ef71428fd089"
    end
    on_intel do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc7/iris-v1.1.0-rc7-x86_64-apple-darwin.tar.gz"
      sha256 "bda1d6f4bab8522e611c7b8688ecd9b67b26ec510b013358bf09eebe8412c00f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc7/iris-v1.1.0-rc7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a799dc395e6e1cb5b860c923d3b5226a896ff398fbce2300e908352a436c170b"
    end
    on_intel do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc7/iris-v1.1.0-rc7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "852cd7c7525d721ecab39a537cc4ee50dbbee354c43ab916352a978aa60bbd84"
    end
  end

  def install
    bin.install "bin/iris"
    helpers = Dir["bin/libiris_*"]
    lib.install helpers unless helpers.empty?
    if Dir.exist?("toolchain")
      (prefix/"toolchain").install Dir["toolchain/*"]
    end
    (pkgshare).install "LLVM_VERSION" if File.exist?("LLVM_VERSION")
    (pkgshare).install "share/iris/iris.png" if File.exist?("share/iris/iris.png")
    (pkgshare/"examples").install Dir["examples/*"] if Dir.exist?("examples")
    generate_completions_from_executable(bin/"iris", "completions")
  end

  test do
    assert_match "iris ", shell_output("#{bin}/iris --version")
    (testpath/"hello.iris").write <<~EOS
      def main() -> i64 {
        return 0
      }
    EOS
    system bin/"iris", "check", testpath/"hello.iris"
  end
end
