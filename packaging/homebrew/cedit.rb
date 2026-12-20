class Cedit < Formula
  desc "Small terminal text editor with nano keys and language-server support"
  homepage "https://github.com/arcbaseproject/cedit"
  url "https://github.com/arcbaseproject/cedit/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "85b4fe3b2ae9095d34e52f9ebe97f7d88246aba5e1e6237c92f5064fea7e6e1a"
  license "GPL-3.0-or-later"
  head "https://github.com/arcbaseproject/cedit.git", branch: "main"

  def install
    system "make", "test"
    system "make", "install", "PREFIX=#{prefix}", "DOCDIR=#{doc}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cedit --version")
  end
end
