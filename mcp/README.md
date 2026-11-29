# CodeGraph (MCP) icin VS Code / Copilot kurulumu

CodeGraph kod tabanini bir bilgi grafigine cevirir; Copilot `codegraph_explore` araciyla bir sembolun kaynagini ve
cagri yollarini tek cagrida alir. Paket: `@colbymchenry/codegraph` (MIT). Banka bilgisayarina kurmadan once IT
onayi alinmali (internetten indirilen bir arac, yerel bir sunucu calistirir).

1. Kurulum (biri yeterli):
   - PowerShell: `irm https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.ps1 | iex`
     (Node gerekmez, kendi calisma ortamini getirir)
   - npm varsa: `npm i -g @colbymchenry/codegraph`
2. Yeni bir terminal acip `codegraph --version` ile kontrol edin.
3. VS Code: Command Palette > "MCP: Open User Configuration" ve `mcp.json` icerigini oraya ekleyin (dosya zaten
   varsa `servers` altina `codegraph` girdisini ekleyin). Daha yeni surumlerde `codegraph install --target=copilot-vscode`
   ayni isi kendisi yapar.
4. Her proje icin bir kez, projenin kokunde: `codegraph init` (`.codegraph/` klasoru olusur; `.gitignore`'a ekleyin).
5. Copilot Chat agent modunda "Tools" listesinde `codegraph` gorunmeli. Genel kurallar dosyasindaki (instructions/AGENTS.md)
   CodeGraph bolumu Copilot'a once bu araci kullanmasini soyler.

## Copilot CLI

1. `copilot` icinde `/mcp add` ile ekleyin: ad `codegraph`, komut `codegraph`, argumanlar `serve --mcp`.
   Ayar `C:\Users\<kullanici>\.copilot\mcp-config.json` dosyasina yazilir.
2. `/mcp` ile `codegraph` sunucusunun listede ve calisir durumda oldugunu kontrol edin.
3. Kabuk yedegi (`codegraph explore`) her seferinde izin sormasin diye `copilot.ps1` `shell(codegraph)` iznini verir
   (KURULUM.md, Copilot'u baslatma).

## Ise yaramiyor gibiyse

Sirayla kontrol edin:

1. Indeks var mi: proje kokunde `.codegraph/` klasoru olmali. Yoksa `codegraph init`. Sonra
   `codegraph explore "BirFonksiyonAdi"` dogru kodu getirmeli; bos donerse sorun indekstedir.
2. Baglanti var mi: VS Code'da agent modu "Tools" listesinde, Copilot CLI'da `/mcp` ciktisinda `codegraph` gorunmeli.
3. Copilot araci cagiriyor mu: CodeGraph sunucusunun kendi kullanim talimatlari Copilot'a iletilmiyor olabilir. Bu
   durumda model rg ile aramaya devam eder ya da araci `projectPath` olmadan cagirip bos sonuc alir. Dogrudan deneyin:
   "codegraph_explore'u projectPath=<reponun tam yolu> ile kullanarak X nasil calisiyor anlat". Bu calisip normal
   sorular calismiyorsa `instructions/AGENTS.md` yuklenmiyordur (KURULUM.md, Genel kurallar) (CodeGraph bolumu once bu araci
   ve `projectPath` vermeyi soyler).
4. Surum: `codegraph --version`; eskiyse `codegraph upgrade`.
