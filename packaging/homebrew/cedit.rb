class Cedit < Formula
  desc "Small terminal text editor with nano keys and language-server support"
  homepage "https://github.com/arcbaseproject/cedit"
  url "https://github.com/arcbaseproject/cedit/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "28464f7b2a9b404660512f2d199b59075cdd4cd5b4b51cc95f4c835f97df7df7"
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
