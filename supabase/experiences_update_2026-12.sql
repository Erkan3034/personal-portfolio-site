-- Aralık 2026 kimlik/tutarlılık güncellemesi.
-- Canlı site deneyimleri Supabase `experiences` tablosundan okur; src/data/experiences.js yalnızca yedek.
-- Supabase Dashboard > SQL Editor'de bir kez çalıştırın (ya da aynı değişiklikleri admin panelden yapın).

begin;

-- 1) Microsoft stajı: resmî ad ve doğrulanamayan metriklerin kaldırılması
update public.experiences set
  role_tr = 'AI Innovators Staj Programı',
  role_en = 'AI Innovators Internship Program',
  org_tr  = 'Microsoft Türkiye',
  org_en  = 'Microsoft Türkiye',
  summary_tr = 'Microsoft Foundry Local üzerinde tamamen cihaz içi çalışan Türkçe bir RAG asistanı (Foundry Core AI) geliştirdim. Program boyunca Microsoft Türkiye üst düzey yöneticileriyle haftalık toplantılarda projeyi aşama aşama sundum; programı sertifikayla tamamladım.',
  summary_en = 'Built Foundry Core AI, a fully on-device Turkish RAG assistant on Microsoft Foundry Local. Presented progress weekly to senior leaders of Microsoft Türkiye and completed the program with a certificate.',
  highlights_tr = array[
    'Dense + BM25 hibrit arama ve RRF ile Türkçeye uygun retrieval katmanı',
    'Uydurma ve tuzak sorularını içeren, cevapları puanlayan bir değerlendirme seti ve 160+ birim testi',
    '2 GB VRAM''li dizüstünde medyan yanıt süresi 15,5 sn; darboğazın üretim değil prompt işleme olduğunu ölçümle gösterdim'
  ],
  highlights_en = array[
    'Turkish-aware retrieval with dense + BM25 hybrid search fused by RRF',
    'Answer-level eval set with unanswerable and trap questions, plus 160+ unit tests',
    'Median response time of 15.5 s on a 2 GB VRAM laptop; showed by measurement that the bottleneck is prompt processing, not generation'
  ]
where org_tr = 'Microsoft Summer School';

-- 2) İSTKA stajı (yoksa ekle)
insert into public.experiences (category, role_tr, role_en, org_tr, org_en, org_url, location_tr, location_en, start_date, end_date, date_precision, summary_tr, summary_en, highlights_tr, highlights_en, tags, sort_order)
select 'work', 'Stajyer Yazılım Geliştirici', 'Software Developer Intern',
  'İSTKA — İstanbul Kalkınma Ajansı', 'İSTKA — Istanbul Development Agency', 'https://www.istka.org.tr/',
  'İstanbul · Ulusal Staj Programı', 'Istanbul · National Internship Program',
  date '2026-06-01', date '2026-09-01', 'year',
  'Personel yönetimi / PDKS sistemi Pernova''yı geliştirip kurum yönetimine sundum; sistem kurumda aktif olarak kullanılıyor.',
  'Built Pernova, a staff management and attendance (PDKS) system, and presented it to the agency''s management; it is in active use there.',
  array['Turnike Excel aktarımından günlük devam raporu, canlı personel durumu, izin ve vardiya yönetimi; 4 seviyeli rol hiyerarşisi',
        'Gerçek kurum verisiyle test edildi; Playwright E2E smoke testleri'],
  array['Daily attendance reports from turnstile Excel exports, live staff status, leave and shift management; 4-level role hierarchy',
        'Tested on real agency data; Playwright E2E smoke tests'],
  array['.NET', 'React', 'PostgreSQL', 'Docker'], 1
where not exists (select 1 from public.experiences where org_tr like 'İSTKA%');

-- 3) Teknomedikal sayısı
update public.experiences set
  summary_tr = replace(summary_tr, '1.000+', '2.500+'),
  summary_en = replace(summary_en, '1,000+', '2,500+')
where summary_tr like '%1.000+%';

-- 4) Marmara: sertifikayla tamamlandı
update public.experiences set
  summary_tr = 'Programı sertifikayla tamamladım.',
  summary_en = 'Completed the program with a certificate.'
where org_tr like 'Marmara Üniversitesi%';

-- 5) Bartın: beklenen mezuniyet ve İngilizce
update public.experiences set
  summary_tr = 'Son sınıf; beklenen mezuniyet Haziran 2027. İngilizce hazırlık programını tamamladım (İngilizce: B1+).',
  summary_en = 'Final year; expected graduation June 2027. Completed the English preparatory program (English: B1+).'
where org_tr = 'Bartın Üniversitesi';

-- 6) Codenthia takipçi sayısı
update public.experiences set
  summary_tr = replace(summary_tr, '7.200+', '8.250+'),
  summary_en = replace(summary_en, '7,200+', '8,250+')
where org_tr = 'Codenthia';

commit;
