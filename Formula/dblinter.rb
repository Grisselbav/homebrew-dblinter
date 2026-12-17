class Dblinter < Formula
  desc "Code analysis and SQL-based testing for APEXlang, PL/SQL, PL/pgSQL and SQL"
  homepage "https://grisselbav.github.io/dbLinter/"
  url "https://github.com/Grisselbav/dbLinter/releases/download/v1.14.0/dblinter-1.14.0.zip"
  sha256 "6db3774a9c2339530d808f276f73bd6875980251f034faac3e19092706eae6d8"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/Grisselbav/homebrew-dblinter/releases/download/dblinter-1.13.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "470d58e21a7fb9e371fcc37f381606b16c3a9d457588ef042c021b0c46c86a87"
  end

  def install
    libexec.install Dir["*"]
    (bin/"dblinter").write_env_script libexec/"dblinter", {}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dblinter version")
  end
end
