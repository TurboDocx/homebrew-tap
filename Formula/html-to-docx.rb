class HtmlToDocx < Formula
  desc "Convert HTML to Word documents"
  homepage "https://github.com/TurboDocx/html-to-docx-blood"
  version "1.25.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/TurboDocx/html-to-docx-blood/releases/download/v1.25.0/html-to-docx-macos-arm64.tar.gz"
      sha256 "0ce73a5c796ee6e755f141174304a520a7a11f09c17c396f4132be25709db622"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TurboDocx/html-to-docx-blood/releases/download/v1.25.0/html-to-docx-linux-arm64.tar.gz"
      sha256 "2190e940a2c7c7f412b3fa4fed6b4d5c6c6e7cfcf9f5f31eece5fe1411137bca"
    end
    on_intel do
      url "https://github.com/TurboDocx/html-to-docx-blood/releases/download/v1.25.0/html-to-docx-linux-x86_64.tar.gz"
      sha256 "77490e10707205c13a472e9c2efcd83b83ee4148cb8c02bd73b543f20dd4f9f5"
    end
  end

  def install
    bin.install "html-to-docx"
  end

  test do
    (testpath/"page.html").write "<h1>Hello</h1>"
    system bin/"html-to-docx", "page.html", "-o", "page.docx"
    assert_equal "PK", (testpath/"page.docx").binread(2)
  end
end
