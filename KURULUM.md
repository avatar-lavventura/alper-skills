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

## Genel kurallar (copilot-instructions.md)

`instructions/copilot-instructions.md`, `~/.claude/CLAUDE.md`'deki kisisel kurallarin Copilot icin kopyasi: commit
mesajinda AI imzasi yok, emoji / em dash / "â" yok, e-posta imzasi, yazim kurallari, kodlama kurallari
(karpathy-guidelines, ponytail, grilling), SQL Server, .cursorignore, PDF tablolari. Bu makineye ozel kisimlar
(Python venv yolu, CodeGraph, Remote Control, RTK) cikarildi.

Kurulum: dosyayi `C:\Users\<kullanici>\.copilot\copilot-instructions.md` olarak kopyalayin; VS Code'u yeniden
baslatin. Her projede gecerli olur. Bu klasor Settings Sync ile tasinmaz, her bilgisayara ayri kopyalanir.
