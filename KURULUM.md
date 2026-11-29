# Copilot icin skill paketi

`coding` dali: 32 skill, yazilim gelistirme skill'leri ve humanizer. Tamami (47) `main` dalinda. Her biri `skills/<ad>/SKILL.md` (Copilot'un bekledigi Agent Skills formati).

## Kurulum (Windows, kisisel skill'ler)

1. Zip'i acin.
2. `skills` klasorunun icindekileri su klasore kopyalayin (yoksa olusturun):
   `C:\Users\<kullanici>\.copilot\skills\`
   Sonuc: `C:\Users\<kullanici>\.copilot\skills\grilling\SKILL.md`, `...\humanizer\SKILL.md` ...
3. VS Code'u yeniden baslatin. Copilot Chat'te agent modunda skill'ler aciklamalarina gore kendiliginden yuklenir;
   adini yazarak da istenebilir ("grilling skill'ini kullan").
4. Gorunmezse VS Code ayarlarinda `chat.useAgentSkills` acik olmali (eski surumlerde varsayilan kapali).

Tek bir proje icin istenirse ayni klasorler reponun `.github/skills/` altina konur.

## Bilinmesi gerekenler

- Bazi skill'ler Claude Code'a ozel araclardan bahseder (alt ajan, Skill araci, plugin komutlari:
  superpowers ve ponytail ailesi). Copilot'ta talimat metni olarak yine ise yarar, ama o araclari cagiran
  adimlar calismaz.
- Script iceren skill'ler: avoid-ai-writing, book-to-skill, brainstorming, brand, design, design-system,
  systematic-debugging, ui-styling, ui-ux-pro-max, writing-skills (Python/JS/shell). Banka bilgisayarinda
  calistirilmadan once IT politikasina uygunluk kontrol edilmeli.
- book-to-skill'e Copilot icin zorunlu baslik (name, description) eklendi; icerik ayni.

- `reverse-engineer-anything`: tersine muhendislik (REA) araclarina dayanir; banka bilgisayarinda kullanmadan once
  IT politikasina bakilmali.

## Pakete alinmayanlar

- `synced/`: claude.ai'nin kendi skill'leri (tarayici, bilgisayar kullanimi, docx/pdf/pptx/xlsx). Claude'a ozel
  araclara bagli, bir kismi Anthropic lisansli.
- `debug-issue`, `explore-codebase`, `refactor-safely`, `review-changes`: baska bir kod grafigi aracinin
  komutlarini cagiriyorlar ve SKILL.md formatinda degiller; Copilot'ta calismazlar.

## `coding` dalinda olmayanlar

Yazilimla ilgisi olmayanlar `main`'de kaldi: academic-paper, academic-paper-reviewer, academic-pipeline,
deep-research, asher-grad-essays, ataturk-soylev, avoid-ai-writing, banner-design, book-to-skill, brand, design,
design-system, slides, ui-ux-pro-max, find-skills.

## Genel kurallar (instructions/AGENTS.md)

`instructions/AGENTS.md` Claude Code ve Copilot CLI'nin ortak kurallari: commit mesaji formati ve AI imzasi yok,
emoji / em dash / "a sapkasi" yok, e-posta imzasi, yazim kurallari, kodlama kurallari (karpathy-guidelines, ponytail,
grilling, dogrulama, once plan), SQL Server, PDF tablolari, kod arama ve CodeGraph. Tek kaynak budur;
kurallar sadece burada degistirilir.

- Claude Code (bu makine): `~/.claude/CLAUDE.md` dosyayi `@~/odea/alper-skills/instructions/AGENTS.md` satiriyla
  ice aktarir. Claude'a ozel kisimlar (skill adlari, venv, Remote Control, RTK) sadece orada kalir.
- Copilot CLI (Windows): repoyu klonlayin (dosya `main` ve `coding` dallarinin ikisinde de var) ve bir kez su komutu calistirin:
  `setx COPILOT_CUSTOM_INSTRUCTIONS_DIRS "C:\path\to\alper-skills\instructions"`. Yeni terminalde Copilot
  `AGENTS.md`'yi oradan okur; guncellemek icin `git pull` yeterli. Eskiden kopyalanan
  `C:\Users\<kullanici>\.copilot\copilot-instructions.md` varsa silin, yoksa kurallar iki kez yuklenir.
  `setx` degiskeni kalici yazar (PowerShell, cmd, VS Code terminali); profile koymayin, her acilista tekrar yazar.
  Profil tercih edilirse `setx` yerine `$PROFILE`'a su satir eklenir (sadece PowerShell oturumlari, kayit defterine
  dokunmaz, acilan oturumda hemen gecerli): `$env:COPILOT_CUSTOM_INSTRUCTIONS_DIRS = "C:\path\to\alper-skills\instructions"`.
  Ikisinden biri yeter. Kontrol: yeni terminalde `echo $env:COPILOT_CUSTOM_INSTRUCTIONS_DIRS` klasor yolunu yazar.

## Copilot'u baslatma (copilot.ps1)

`copilot.ps1`, `copilot` komutunu sadece okuyan arama ve test komutlarina (rg, codegraph, git status/diff/log/show,
pytest, ls, cat) izin verilmis olarak calistirir; `rm` ve `Remove-Item` yasak. PowerShell profiline
(`notepad $PROFILE`) bir satir ekleyin: `. C:\path\to\alper-skills\copilot.ps1`.
`--no-remote` ile de baslatir: oturum tarayicidan (github.com, GitHub Mobile) yonetilemez.

## Oturumlarin GitHub'a gitmesini kapatma

Copilot CLI oturumlari varsayilan olarak GitHub hesabina senkronlanir ve github.com'da gorunur (yazilan her sey ve
okunan dosya icerikleri dahil). Kapatmak icin `C:\Users\<kullanici>\.copilot\settings.json` dosyasina ekleyin:

```json
{
  "remoteExport": false,
  "remoteSessions": false
}
```

`remoteExport` senkronu, `remoteSessions` tarayicidan yonetmeyi kapatir. Business/Enterprise lisansinda asil karar
yoneticinin "Store local sessions in the Cloud" politikasindadir; kapaliysa CLI "Disabled by policy" gosterir.
Daha once senkronlanan oturumlar github.com'da kalir, oradan silinmeli.

## CodeGraph indeksini guncel tutma

`scripts\install-codegraph-hooks.ps1 C:\path\to\odea`: `.codegraph` indeksi olan her repoya `post-merge` ve
`post-checkout` hook'u kurar; `git pull` ve dal degisiminden sonra `codegraph sync` arka planda calisir. Her bilgisayarda
bir kez, yeni bir repo klonlayinca tekrar calistirin. Copilot acikken degisiklikleri zaten CodeGraph'in kendi izleyicisi yakalar.

## Agent'lar (Copilot CLI)

`agents/arastirmaci.agent.md`: sadece okuyan arastirmaci agent (once CodeGraph, sonra rg; kisa ozet ve `dosya:satir`).
Kurulum: `C:\Users\<kullanici>\.copilot\agents\` klasorune kopyalayin. Copilot CLI'da `/agent` ile secilir ya da
"arastirmaci agent'i ile X'i bul" diye istenir.

## Repo talimatlari

Copilot CLI reponun kokundeki `CLAUDE.md`, `AGENTS.md` ve `.github/copilot-instructions.md` dosyalarini okur. odea
altindaki repolarin `CLAUDE.md`'si yapiyi, test komutlarini ve dokunulmayacak yerleri anlatir; ayrica dosya gerekmez.
