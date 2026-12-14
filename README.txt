GIAI TOAN AI - ma nguon app jailbreak iOS 10 (armv7 / 32-bit)

1. Tao repo moi tren github.com (Public hoac Private).
2. Upload TOAN BO noi dung thu muc nay len repo (keo tha). Neu thu muc an
   .github khong len: Add file > Create new file, ten file:
   .github/workflows/build.yml  roi dan noi dung build.yml vao.
3. Vao tab Actions > "Build deb (armv7, iOS 10)" > Run workflow.
4. Khi xong (dau tich xanh), mo lan chay do, keo xuong muc Artifacts,
   tai "GiaiToanAI-deb" (file zip chua .deb).
5. Chep .deb vao iPad, cai bang Filza hoac: dpkg -i ten_file.deb  roi uicache.
6. Mo app > Cai dat API > dan Google API key (Gemini).

Neu build loi, copy dong loi do trong log cua buoc bi do va gui lai.
