---
description: Degisiklikleri kurallara uygun commit edip push et
agent: agent
---
Degisiklikleri commit edip push et:

1. `git status` ile degisen dosyalari goster. `git add -A` ya da `git add .` kullanma; sadece bu isle ilgili
   dosyalari tek tek ekle. Ilgisiz ya da gecici dosya varsa sor.
2. Commit mesaji Turkce, ASCII (ozel Turkce harf yok), tek satir, ne degistigini ve neden degistigini soyler.
   AI imzasi, `Co-Authored-By` ya da benzeri satir ekleme. Emoji ve em dash kullanma.
3. Ana dalda (`main`/`master`) isen once dal ac ya da sor; proje kurali farkliysa onu uygula (ornek: `dev`).
4. Push et, sonra commit kimligini ve dali tek satirla bildir.
