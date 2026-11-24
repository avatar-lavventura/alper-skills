---
description: Son commit'lerde degisen ve sunucuya elle kopyalanacak dosyalari listele
agent: agent
---
Sunucuya elle kopyalanacak dosyalarin listesini cikar:

1. Kullaniciya son hangi commit'te sunucuyu guncelledigini sor (bilinmiyorsa son 10 commit'i goster).
2. `git diff --name-only <o commit>..HEAD` ile degisen dosyalari bul.
3. Tablo halinde ver: klasor, dosya, neden degisti (commit mesajindan).
4. Kopyalanmamasi gerekenleri ayri yaz: sunucuda elle degistirilen ayar dosyalari (ornek: `shared/skor_ayi.py`),
   test dosyalari, dokumanlar.
5. Sonda hangi notebook'larin kernel'i yeniden baslatilip calistirilacagini sirasiyla yaz.
