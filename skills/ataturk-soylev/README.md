# ataturk-soylev — Claude Code Skill

A Claude Code skill built from **Atatürk'ün Söylev ve Demeçleri I–III** (Atatürk's Speeches and Declarations, Volumes I–III), compiled by the Atatürk Araştırma Merkezi. Not to be confused with *Nutuk* — see the note in Source Material below.

The skill extracts Atatürk's rhetorical frameworks, political philosophy, and governance techniques as reusable tools — not as a historical summary, but as a practical toolkit for reasoning about legitimacy, reform, persuasion, and state-building.

---

## What's inside

```
SKILL.md          — core frameworks + chapter index (loaded on every invocation)
chapters/         — 10 period summaries, loaded on demand
  ch01  Direniş 1906–1919        resistance movement, legitimacy chain
  ch02  TBMM 1920                founding the assembly, extraordinary authority
  ch03  Kurtuluş Savaşı 1921–22  war of independence, military-political separation
  ch04  Cumhuriyet 1923          republic declaration, sequenced reform
  ch05  Erken Reformlar 1924–27  civil code, education, press freedom paradox
  ch06  İnkılâp 1928–32          alphabet reform, etatism, Serbest Fırka experiment
  ch07  Kalkınma 1933–36         tenth anniversary, five-year plan, Montreux
  ch08  Son Dönem 1937–38        three-force integration, maritime vision
  ch09  Halka Hitap Vol.II       public addresses, audience-specific framing
  ch10  Basın Demeçleri Vol.III  press statements, foreign press framework
glossary.md       — 40+ key terms and institutions
patterns.md       — 9 named rhetoric and governance patterns
cheatsheet.md     — decision tables, argument routing, anti-patterns
```

---

## Installation

### Claude Code (global)

```bash
mkdir -p ~/.claude/skills
git clone https://github.com/avatar-lavventura/ataturk-soylev ~/.claude/skills/ataturk-soylev
```

### Amp (global)

```bash
mkdir -p ~/.config/agents/skills
git clone https://github.com/avatar-lavventura/ataturk-soylev ~/.config/agents/skills/ataturk-soylev
```

After cloning, restart your Claude Code session. The skill appears automatically in the available skills list.

---

## Usage

In Claude Code, invoke with:

```
/ataturk-soylev
/ataturk-soylev <topic or question>
/ataturk-soylev ch04
```

Or load it mid-conversation:

```
ataturk-soylev skill: meşruiyet nasıl inşa edilir?
```

---

## 10 Example Questions / 10 Örnek Soru

### In English

1. **"How did Atatürk build legitimacy from nothing when the Ottoman government still existed?"**
   → The legitimacy chain framework (ch01, ch02): national will → congress → executive → action. Authority is performed, not declared.

2. **"I need to push through a major structural reform. What's the argument against 'you're moving too fast'?"**
   → The radicalism defense (ch05): slow reform gives opposition time to organize. Speed is strategic, not reckless.

3. **"How do you report bad news to stakeholders after a hard campaign?"**
   → Legislative accountability pattern (ch03): include the near-failures, explain the recovery. Sanitized victory narratives are less credible than honest difficulty.

4. **"We need to pass several controversial policies. How do we sequence them?"**
   → Sequenced reform framework (ch04): each change creates a new baseline before the next shock. Plan the full sequence before the first step.

5. **"How do you argue for fundamental change to an international audience that doesn't share your context?"**
   → Foreign press framework (ch10): argue from their stated values, not your historical narrative. Self-determination, rule of law, territorial integrity — use their framework against their actions.

6. **"My organization is stagnating. How do I diagnose what's broken?"**
   → Three-force integration model (ch08): map state (governance), thought (culture/knowledge), and economy (production). Deficiency in one drains all three. Find the weak link.

7. **"How do I distinguish acceptable opposition from opposition that must be confronted?"**
   → Policy vs. foundation opposition (ch06): policy opposition contests decisions; it is acceptable. Opposition to the reforms' foundations is treated as existential.

8. **"I'm presenting to farmers / teachers / investors — how do I adapt the same core argument?"**
   → Audience-specific framing (ch09): the argument stays constant; the proof-points change. Farmers get plow types and harvest yields. Investors get budget figures and returns.

9. **"How do you announce a major institutional change without it feeling like a rupture?"**
   → Naming the reality (ch04): frame the new form as the correct name for what already exists. "The Republic is not new — it is the name for what has actually been operating since 1920."

10. **"What's the argument for investing in education when the return is 20 years away?"**
    → Education as compounding infrastructure (ch05): each literate generation produces the next with less state cost. The school is the only institution that treats root cause, not symptoms.

---

### Türkçe

1. **"Osmanlı hükümeti hâlâ ayaktayken Atatürk meşruiyeti nasıl sıfırdan inşa etti?"**
   → Meşruiyet zinciri (ch01, ch02): milli irade → kongre → icra heyeti → eylem. Meşruiyet ilan edilmez; fiilen üretilir.

2. **"Büyük bir yapısal reform geçirmem lazım. 'Çok hızlı gidiyorsunuz' itirazına nasıl cevap veririm?"**
   → Radikalizm savunması (ch05): yavaş reform muhalefete örgütlenme zamanı tanır. Hız, tedbirsizlik değil; stratejik bir tercihtir.

3. **"Zorlu bir kampanya sonrası kötü haberi nasıl aktarırım?"**
   → Meclis'e hesap verme kalıbı (ch03): neredeyse başarısız olunan anları dahil et, toparlanmayı açıkla. Temizlenmiş zafer anlatıları, dürüst güçlük kabulünden daha az inandırıcıdır.

4. **"Birden fazla tartışmalı karar almamız gerekiyor. Nasıl sıralayalım?"**
   → Sıralı reform çerçevesi (ch04): her değişim bir sonraki şok için yeni bir başlangıç noktası oluşturur. Tam sırayı ilk adımdan önce planla.

5. **"Bağlamımı bilmeyen uluslararası bir kitleye temel bir değişikliği nasıl savunurum?"**
   → Dış basın çerçevesi (ch10): kendi tarihsel anlatından değil, kitlenin kendi kabul ettiği değerlerden argüman üret. Kendi çerçevelerini onlara karşı kullan.

6. **"Örgütüm durgunlaştı. Neyin bozuk olduğunu nasıl teşhis ederim?"**
   → Üç kuvvet entegrasyon modeli (ch08): devlet (yönetim), düşünce (kültür/bilgi), ekonomi (üretim). Birindeki eksiklik hepsini zayıflatır. Zayıf halkayı bul.

7. **"Kabul edilebilir muhalefeti, karşı durulması gereken muhalefetten nasıl ayırt ederim?"**
   → Politika - temel muhalefeti ayrımı (ch06): politika muhalefeti kararları sorgular; kabul edilebilir. İnkılabın temellerini sorgulayan muhalefet varoluşsal tehdit olarak ele alınır.

8. **"Çiftçilere / öğretmenlere / yatırımcılara sunum yapıyorum; aynı argümanı nasıl uyarlarım?"**
   → Kitleye özgü çerçeveleme (ch09): argüman sabittir; kanıt noktaları değişir. Çiftçiye pulluk tipi, yatırımcıya bütçe rakamı.

9. **"Büyük bir kurumsal değişimi kopuş gibi hissettirmeden nasıl duyururum?"**
   → Gerçeği isimlendirme (ch04): yeni formu zaten var olanın doğru adı olarak çerçevele. "Cumhuriyet yeni değil; 1920'den beri fiilen işleyen şeyin adıdır."

10. **"Geri dönüşü 20 yıl sonra gelecek eğitim yatırımının argümanı nedir?"**
    → Eğitim altyapısı (ch05): her okuryazar nesil bir sonrakini daha az devlet maliyetiyle üretir. Okul, semptomu bastırmak yerine kökteki nedeni tedavi eden tek kurumdur.

---

## Source Material

**Atatürk'ün Söylev ve Demeçleri I–III**
Published by Atatürk Araştırma Merkezi, 5th edition (2006).
Volume I: TBMM and CHP Congress speeches (1919–1938)
Volume II: Public addresses (1906–1938)
Volume III: Press statements and diplomatic declarations (1918–1937)

> **Söylev ve Demeçleri vs. Nutuk:** "Söylev" (speech) is a common Turkish word and appears in both titles, but these are different documents. *Söylev ve Demeçleri I–III* is a three-volume compilation of hundreds of shorter speeches, declarations, and press statements from 1906–1938. *Nutuk* (also known as "Söylev") is a single 36-hour address delivered to the CHP Congress in 1927, published as a standalone book of roughly 600 pages. This skill covers the three-volume collection only. Nutuk would warrant its own skill.

---

## How the skill was built

Generated with the [book-to-skill](https://github.com/alper/book-to-skill) converter for Claude Code. Text was extracted using pdfminer; frameworks, patterns, and summaries were synthesized from direct reading of the source speeches — not from secondary literature.

---

## License

MIT. The extracted frameworks and summaries in this skill are original synthesis work. The underlying speeches are in the public domain.
