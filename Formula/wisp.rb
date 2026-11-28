class Wisp < Formula
  desc "Small Linux & macOS shell in C++17 with Lua 5.4 and structured pipelines"
  homepage "https://github.com/Hinikaa/wisp"
  url "https://github.com/Hinikaa/wisp/archive/refs/tags/v3.3.0.tar.gz"
  sha256 "765c87c8b698d80f39fdb43ac2866927d8e65c49279159f037e2fc9f0e7321de"
  license "MIT"

  depends_on "pkg-config" => :build
  depends_on "lua@5.4"

  def install
    lua = Formula["lua@5.4"]
    ENV.prepend_path "PKG_CONFIG_PATH", lua.opt_lib/"pkgconfig"
    system "make", "wisp", "STATIC_CXX="
    bin.install "wisp"
    doc.install "example-init.lua", "README.md"
  end

  test do
    assert_match "wisp #{version}", shell_output("#{bin}/wisp --version")
    assert_equal "2\n", shell_output("#{bin}/wisp -c ':1 + 1'")
  end
end
