# typed: false
# frozen_string_literal: true

class Iris < Formula
  desc "Compiled systems, AI/ML, and UI programming language (compiler, LSP, DAP, REPL)"
  homepage "https://github.com/Eclipse-Softworks/IRIS"
  version "1.1.0-rc8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc8/iris-v1.1.0-rc8-aarch64-apple-darwin.tar.gz"
      sha256 "4c319e8f0a956d61bd434e7533e41b108584613ca264b11084188ee82afe47d7"
    end
    on_intel do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc8/iris-v1.1.0-rc8-x86_64-apple-darwin.tar.gz"
      sha256 "d91969a5dee0bbdb8d1cf060d99058a416609abdaf7a352098bc8aa105ce9098"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc8/iris-v1.1.0-rc8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb32095b03e620f29b1a43c18e7333b31b4de70cca6d29b5e65d8c829e787fc2"
    end
    on_intel do
      url "https://github.com/Eclipse-Softworks/IRIS/releases/download/v1.1.0-rc8/iris-v1.1.0-rc8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f917ce5de7ff341de4e3b98a128bbcfaf4b5d416d18c39f895f86c000c97f026"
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
