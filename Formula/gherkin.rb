# Generated with JReleaser 1.27.0 at 2026-12-07T23:14:32.393451302Z

class Gherkin < Formula
  desc "Commandline interface to work Gherkin documents"
  homepage "https://cucumber.io"
  version "0.1.2"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-aarch_64.zip"
    sha256 "b1e0d779105770fee437869dff09fc5f217a2d403e7b86d887a3b72ed826136f"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-x86_64.zip"
    sha256 "f9e705621bbc36d02ff77efa287943c8b49f5b5d1a04cd730deeddb51a980713"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-aarch_64.zip"
    sha256 "f2819630d8e59e5b93d4deaf4a6058ba214c3d17b3262431ba3e3a68b8836b8c"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-x86_64.zip"
    sha256 "97f129fc86cbb79e83e7ba625cde7cb2ee9ac56109483be65ce200ee72bcd891"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gherkin" => "gherkin"
  end

  def post_install
    if OS.mac?
      Dir["#{libexec}/lib/**/*.dylib"].each do |dylib|
        chmod 0664, dylib
        MachO::Tools.change_dylib_id(dylib, "@rpath/#{File.basename(dylib)}")
        MachO.codesign!(dylib)
        chmod 0444, dylib
      end
    end
  end

  test do
    output = shell_output("#{bin}/gherkin --version")
    assert_match "0.1.2", output
  end
end
