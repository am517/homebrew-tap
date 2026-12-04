class Daniel < Formula
  desc "Catalog windup: takes handoffs and keeps the library"
  homepage "https://github.com/am517/windups"
  # No tagged release includes Daniel yet. url and sha256 will be filled when
  # the next windups release is tagged. Until then this formula is HEAD-only.
  license "MIT"
  head "https://github.com/am517/windups.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "rust" => :build

  def install
    # windups is a Cargo workspace; Daniel lives in daniel/
    system "cargo", "install", *std_cargo_args(path: "daniel")
    pkgshare.install "daniel/config/daniel.toml" => "config.toml.example"
  end

  def caveats
    <<~EOS
      Copy the example config:
        mkdir -p ~/.config/windups/daniel
        cp #{opt_pkgshare}/config.toml.example ~/.config/windups/daniel/config.toml
    EOS
  end

  test do
    help = shell_output("#{bin}/daniel --help")
    assert_match(/daniel /, help)
    assert_match(/Usage:/, help)
  end
end
