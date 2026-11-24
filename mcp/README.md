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
5. Copilot Chat agent modunda "Tools" listesinde `codegraph` gorunmeli. Genel kurallar dosyasindaki (copilot-instructions.md)
   CodeGraph bolumu Copilot'a once bu araci kullanmasini soyler.
