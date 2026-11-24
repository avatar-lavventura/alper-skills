# Prompt dosyalari (Copilot Chat'te /komut)

| Dosya | Komut | Ne yapar |
|---|---|---|
| `commit-push.prompt.md` | `/commit-push` | Kurallara uygun commit ve push (Turkce ASCII mesaj, AI imzasi yok, `add -A` yok) |
| `mudure-ozet.prompt.md` | `/mudure-ozet` | Teknik sonucu yoneticiye kisa Turkce mesaja cevirir |
| `sunucu-dosyalari.prompt.md` | `/sunucu-dosyalari` | Sunucuya elle kopyalanacak dosyalarin listesi |

Kurulum: VS Code > Command Palette > "Chat: New Prompt File" > "User Data" klasorunu acip bu dosyalari oraya
kopyalayin (her projede gecerli). Sadece bir proje icin: reponun `.github/prompts/` klasorune koyun.
Chat'te `/` yazinca komutlar listelenir.
