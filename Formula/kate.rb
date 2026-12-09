class Kate < Formula
  desc "Archive artwork as lossless JPEG XL (image windup)"
  homepage "https://github.com/am517/windups"
  url "https://github.com/am517/windups/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "dd7e1ec11da8c21fb582dbbd61839b5679c43fc6ebb7baf0c3bfb8ca55aa5bbe"
  license "MIT"
  head "https://github.com/am517/windups.git", branch: "main"

  depends_on "rust" => :build
  depends_on "jpeg-xl"

  def install
    system "cargo", "install", *std_cargo_args(path: "kate")
    pkgshare.install "kate/config/kate.toml" => "config.toml.example"
  end

  def caveats
    <<~EOS
      Archived JPEG XL files default to Kate's data folder, under archive/.
      To choose another folder, set [archive] dir in:
        ~/.config/windups/kate/config.toml
      Example config:
        #{opt_pkgshare}/config.toml.example
    EOS
  end

  test do
    assert_match(/kate /, shell_output("#{bin}/kate --version"))
    assert_match(/archive/, shell_output("#{bin}/kate --help"))
  end
end
