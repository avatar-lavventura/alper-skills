---
description: Degisiklikleri kurallara uygun commit edip push et
agent: agent
---
Degisiklikleri commit edip push et:

1. `git status` ile degisen dosyalari goster. `git add -A` ya da `git add .` kullanma; sadece bu isle ilgili
   dosyalari tek tek ekle. Ilgisiz ya da gecici dosya varsa sor.
2. Commit mesaji Turkce, ASCII (ozel Turkce harf yok), genel kurallardaki formatta: baslik en fazla 50 karakter,
   buyuk harfle baslar, emir kipinde ("Duzelt", "Ekle", "Guncelle", "Kaldir"), sonunda nokta yok. Gerekirse bir bos
   satir ve 72 karakterde satira bolunmus govde: ne degisti ve neden. Kullanmadan once bu kurallara uydugunu kontrol
   et. AI imzasi, `Co-Authored-By` ya da benzeri satir ekleme. Emoji ve em dash kullanma.
3. Ana dalda (`main`/`master`) isen once dal ac ya da sor; proje kurali farkliysa onu uygula (ornek: `dev`).
4. Push et, sonra commit kimligini ve dali tek satirla bildir.
