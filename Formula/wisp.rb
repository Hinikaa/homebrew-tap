class Wisp < Formula
  desc "Small Linux & macOS shell in C++17 with Lua 5.4 and structured pipelines"
  homepage "https://github.com/Hinikaa/wisp"
  url "https://github.com/Hinikaa/wisp/archive/refs/tags/v3.3.0.tar.gz"
  sha256 "1de3f78b955f29a0d0e01fd57b747737f41e0dd0b28b1a0db9f66081b9d04570"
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
