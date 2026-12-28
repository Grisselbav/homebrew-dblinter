class Dblinter < Formula
  desc "Code analysis and SQL-based testing for APEXlang, PL/SQL, PL/pgSQL and SQL"
  homepage "https://grisselbav.github.io/dbLinter/"
  url "https://github.com/Grisselbav/dbLinter/releases/download/v1.15.0/dblinter-1.15.0.zip"
  sha256 "117acaae99d4ad94353d6d94185f1d6b469d3a986684ee7d19c73d50e41f53a4"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/Grisselbav/homebrew-dblinter/releases/download/dblinter-1.15.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "92ac2c00087c609e39514cbdb3850a24731688f16c392212ff34e89d6906c443"
  end

  def install
    libexec.install Dir["*"]
    (bin/"dblinter").write_env_script libexec/"dblinter", {}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dblinter version")
  end
end
