USE VeterinerKlinigiDB;
GO

-- 1. HAYVAN_TURU TABLOSU

INSERT INTO HAYVAN_TURU (tur_kodu, tur_adi)
VALUES
('T001', N'Kedi'),
('T002', N'Köpek'),
('T003', N'Tavşan'),
('T004', N'Muhabbet Kuşu'),
('T005', N'Hamster'),
('T006', N'Papağan'),
('T007', N'Kaplumbağa'),
('T008', N'Ginepig'),
('T009', N'Kanarya'),
('T010', N'At');
GO

-- 2. HAYVAN TABLOSU

INSERT INTO HAYVAN
(cip_no, hayvan_adi, irk, dogum_tarihi, tur_kodu)
VALUES
('C001', N'Pamuk', N'Van Kedisi', '20220315', 'T001'),
('C002', N'Max', N'Golden Retriever', '20210520', 'T002'),
('C003', N'Boncuk', N'Tekir', '20230712', 'T001'),
('C004', N'Karabaş', N'Kangal', '20200210', 'T002'),
('C005', N'Pofuduk', N'Hollanda Lop', '20240118', 'T003'),
('C006', N'Maviş', N'İngiliz Muhabbet Kuşu', '20230825', 'T004'),
('C007', N'Fındık', N'Suriye Hamsterı', '20250514', 'T005'),
('C008', N'Luna', N'British Shorthair', '20220409', 'T001'),
('C009', N'Charlie', N'Poodle', '20230322', 'T002'),
('C010', N'Rio', N'Jako', '20200617', 'T006'),
('C011', N'Tosbik', N'Kara Kaplumbağası', '20190511', 'T007'),
('C012', N'Tarçın', N'Abyssinian', '20240903', 'T008'),
('C013', N'Limon', N'Gloster', '20240219', 'T009'),
('C014', N'Şimşek', N'Arap Atı', '20180615', 'T010'),
('C015', N'Zeytin', N'Scottish Fold', '20231008', 'T001');
GO

-- 3. SAHIP TABLOSU

INSERT INTO SAHIP
(tc_no, sahip_adi, e_posta)
VALUES
('10000000001', N'Ayşe Yılmaz', N'ayse@example.com'),
('10000000002', N'Mehmet Demir', N'mehmet@example.com'),
('10000000003', N'Elif Kaya', N'elif@example.com'),
('10000000004', N'Ahmet Şahin', N'ahmet@example.com'),
('10000000005', N'Zeynep Çelik', N'zeynep@example.com'),
('10000000006', N'Emre Arslan', N'emre@example.com'),
('10000000007', N'Selin Yıldız', N'selin@example.com'),
('10000000008', N'Burak Aydın', N'burak@example.com'),
('10000000009', N'İrem Özdemir', N'irem@example.com'),
('10000000010', N'Can Koç', N'can@example.com'),
('10000000011', N'Deniz Aksoy', N'deniz@example.com'),
('10000000012', N'Ece Karaca', N'ece@example.com');
GO

-- 4. SAHIP_TELEFON TABLOSU

INSERT INTO SAHIP_TELEFON
(tc_no, sahip_telefonu)
VALUES
('10000000001', '05000000001'),
('10000000001', '05000000002'),
('10000000002', '05000000003'),
('10000000003', '05000000004'),
('10000000003', '05000000005'),
('10000000004', '05000000006'),
('10000000005', '05000000007'),
('10000000006', '05000000008'),
('10000000006', '05000000009'),
('10000000007', '05000000010'),
('10000000008', '05000000011'),
('10000000009', '05000000012'),
('10000000009', '05000000013'),
('10000000010', '05000000014'),
('10000000011', '05000000015'),
('10000000012', '05000000016');
GO

-- 5. SAHIPLIK TABLOSU

INSERT INTO SAHIPLIK
(tc_no, cip_no, baslangic_tarihi, bitis_tarihi)
VALUES
-- Geçmiş sahiplik kayıtları
('10000000001', 'C003', '20230901', '20261031'),
('10000000004', 'C008', '20220615', '20260930'),
('10000000007', 'C012', '20241110', '20261130'),

-- Güncel sahiplik kayıtları
('10000000001', 'C001', '20220510', NULL),
('10000000002', 'C002', '20210715', NULL),
('10000000003', 'C003', '20261101', NULL),
('10000000004', 'C004', '20200420', NULL),
('10000000005', 'C005', '20240310', NULL),
('10000000006', 'C006', '20231015', NULL),
('10000000007', 'C007', '20250701', NULL),
('10000000008', 'C008', '20261001', NULL),
('10000000009', 'C009', '20230520', NULL),
('10000000010', 'C010', '20200910', NULL),
('10000000011', 'C011', '20190815', NULL),
('10000000012', 'C012', '20261201', NULL),
('10000000001', 'C013', '20240415', NULL),
('10000000002', 'C014', '20190110', NULL),
('10000000003', 'C015', '20231220', NULL);
GO

-- 6. PERSONEL TABLOSU

INSERT INTO PERSONEL
(sicil_no, ad_soyad)
VALUES
-- Veteriner olarak görev yapacak personeller
('P001', N'Berk Yılmaz'),
('P002', N'Sude Demir'),
('P003', N'Kerem Aydın'),
('P004', N'İrem Şahin'),
('P005', N'Arda Çelik'),
('P006', N'Eylül Kaya'),
('P007', N'Mert Arslan'),
('P008', N'Derya Koç'),
('P009', N'Kaan Özdemir'),
('P010', N'Buse Aksoy'),

-- Teknisyen olarak görev yapacak personeller
('P011', N'Onur Yıldız'),
('P012', N'Nazlı Karaca'),
('P013', N'Barış Kurt'),
('P014', N'Yağmur Güneş'),
('P015', N'Furkan Kılıç'),
('P016', N'Ceren Polat'),
('P017', N'Tolga Erdem'),
('P018', N'Damla Öztürk'),
('P019', N'Yiğit Çetin'),
('P020', N'Melis Acar');
GO

-- 7. VETERINER TABLOSU

INSERT INTO VETERINER
(sicil_no, diploma_no)
VALUES
('P001', 'VET-2012-001'),
('P002', 'VET-2014-002'),
('P003', 'VET-2015-003'),
('P004', 'VET-2016-004'),
('P005', 'VET-2017-005'),
('P006', 'VET-2018-006'),
('P007', 'VET-2019-007'),
('P008', 'VET-2020-008'),
('P009', 'VET-2021-009'),
('P010', 'VET-2022-010');
GO

-- 8. TEKNISYEN TABLOSU

INSERT INTO TEKNISYEN
(sicil_no, sertifika_duzeyi)
VALUES
('P011', N'İleri'),
('P012', N'Orta'),
('P013', N'Temel'),
('P014', N'İleri'),
('P015', N'Orta'),
('P016', N'Temel'),
('P017', N'İleri'),
('P018', N'Orta'),
('P019', N'İleri'),
('P020', N'Temel');
GO

-- 9. PERSONEL_TELEFON TABLOSU

INSERT INTO PERSONEL_TELEFON
(sicil_no, telefon)
VALUES
('P001', '05100000001'),
('P001', '05100000002'),
('P002', '05100000003'),
('P003', '05100000004'),
('P004', '05100000005'),
('P005', '05100000006'),
('P005', '05100000007'),
('P006', '05100000008'),
('P007', '05100000009'),
('P008', '05100000010'),
('P009', '05100000011'),
('P010', '05100000012'),
('P010', '05100000013'),
('P011', '05100000014'),
('P012', '05100000015'),
('P013', '05100000016'),
('P014', '05100000017'),
('P015', '05100000018'),
('P015', '05100000019'),
('P016', '05100000020'),
('P017', '05100000021'),
('P018', '05100000022'),
('P019', '05100000023'),
('P020', '05100000024');
GO

-- 10. VETERINER_UZMANLIK TABLOSU

INSERT INTO VETERINER_UZMANLIK
(sicil_no, uzmanlik_alani)
VALUES
('P001', N'İç Hastalıkları'),
('P001', N'Kardiyoloji'),
('P002', N'Cerrahi'),
('P002', N'Ortopedi'),
('P003', N'Dermatoloji'),
('P004', N'Göz Hastalıkları'),
('P005', N'İç Hastalıkları'),
('P005', N'Gastroenteroloji'),
('P006', N'Egzotik Hayvan Hastalıkları'),
('P007', N'Doğum ve Jinekoloji'),
('P008', N'Kardiyoloji'),
('P008', N'İç Hastalıkları'),
('P009', N'Cerrahi'),
('P010', N'Nöroloji'),
('P010', N'Ortopedi');
GO

-- 11. KLINIK TABLOSU

INSERT INTO KLINIK
(klinik_kodu, klinik_adi, telefon, il, ilce, acik_adres, sorumlu_sicil_no)
VALUES
('K001', N'Pati Dostu Veteriner Kliniği',
'02160000001', N'İstanbul', N'Kadıköy',
N'Moda Mahallesi, Bahar Sokak No:12', 'P001'),

('K002', N'Minik Patiler Veteriner Kliniği',
'02120000002', N'İstanbul', N'Beşiktaş',
N'Abbasağa Mahallesi, Çınar Sokak No:8', 'P002'),

('K003', N'Can Dostum Veteriner Kliniği',
'02160000003', N'İstanbul', N'Üsküdar',
N'Altunizade Mahallesi, Gül Sokak No:15', 'P003'),

('K004', N'PetLife Veteriner Kliniği',
'02120000004', N'İstanbul', N'Şişli',
N'Merkez Mahallesi, Lale Sokak No:20', 'P004'),

('K005', N'Mavi Pati Veteriner Kliniği',
'02160000005', N'İstanbul', N'Ataşehir',
N'Atatürk Mahallesi, Menekşe Sokak No:5', 'P005'),

('K006', N'Doğa Veteriner Kliniği',
'03120000006', N'Ankara', N'Çankaya',
N'Bahçelievler Mahallesi, Park Sokak No:18', 'P006'),

('K007', N'Sevgi Veteriner Kliniği',
'03120000007', N'Ankara', N'Keçiören',
N'Etlik Mahallesi, Deniz Sokak No:22', 'P007'),

('K008', N'VetCare Veteriner Kliniği',
'02320000008', N'İzmir', N'Karşıyaka',
N'Bostanlı Mahallesi, Sahil Sokak No:10', 'P008'),

('K009', N'Mutlu Patiler Veteriner Kliniği',
'02320000009', N'İzmir', N'Bornova',
N'Erzene Mahallesi, Çiçek Sokak No:7', 'P009'),

('K010', N'Hayat Veteriner Kliniği',
'02240000010', N'Bursa', N'Nilüfer',
N'İhsaniye Mahallesi, Umut Sokak No:14', 'P010');
GO

-- 12. CALISIR TABLOSU

INSERT INTO CALISIR
(sicil_no, klinik_kodu, baslangic_tarihi, bitis_tarihi)
VALUES

-- Veterinerlerin geçmiş çalışma kayıtları
('P001', 'K002', '20150110', '20191231'),
('P002', 'K003', '20160315', '20201231'),
('P003', 'K001', '20170601', '20211231'),
('P004', 'K005', '20180520', '20221231'),
('P005', 'K004', '20190115', '20231231'),

-- Veterinerlerin güncel çalışma kayıtları
('P001', 'K001', '20200101', NULL),
('P002', 'K002', '20210101', NULL),
('P003', 'K003', '20220101', NULL),
('P004', 'K004', '20230101', NULL),
('P005', 'K005', '20240101', NULL),
('P006', 'K006', '20200315', NULL),
('P007', 'K007', '20210610', NULL),
('P008', 'K008', '20220820', NULL),
('P009', 'K009', '20230215', NULL),
('P010', 'K010', '20240410', NULL),

-- Teknisyenlerin güncel çalışma kayıtları
('P011', 'K001', '20210301', NULL),
('P012', 'K002', '20220415', NULL),
('P013', 'K003', '20230510', NULL),
('P014', 'K004', '20230620', NULL),
('P015', 'K005', '20240701', NULL),
('P016', 'K006', '20210815', NULL),
('P017', 'K007', '20220910', NULL),
('P018', 'K008', '20231005', NULL),
('P019', 'K009', '20241112', NULL),
('P020', 'K010', '20250120', NULL);
GO

-- 13. MUAYENE TABLOSU

INSERT INTO MUAYENE
(cip_no, muayene_sira_no, klinik_kodu,
sicil_no, muayene_tarihi, sikayet, tani)
VALUES

-- İlk muayene kayıtları
('C001', 1, 'K001', 'P001',
DATEADD(DAY,-120,GETDATE()),
N'İştahsızlık', N'Gastrit'),

('C002', 1, 'K002', 'P002',
DATEADD(DAY,-110,GETDATE()),
N'Topallama', N'Kas zorlanması'),

('C003', 1, 'K003', 'P003',
DATEADD(DAY,-35,GETDATE()),
N'Kaşıntı', N'Alerjik dermatit'),

('C004', 1, 'K004', 'P004',
DATEADD(DAY,-95,GETDATE()),
N'Göz kızarıklığı', N'Konjonktivit'),

('C005', 1, 'K005', 'P005',
DATEADD(DAY,-80,GETDATE()),
N'Sindirim problemi', N'Gastroenterit'),

('C006', 1, 'K006', 'P006',
DATEADD(DAY,-75,GETDATE()),
N'Tüy dökülmesi', N'Vitamin eksikliği'),

('C007', 1, 'K007', 'P007',
DATEADD(DAY,-70,GETDATE()),
N'Halsizlik', N'Beslenme bozukluğu'),

('C008', 1, 'K008', 'P008',
DATEADD(DAY,-60,GETDATE()),
N'Nefes darlığı', N'Kalp rahatsızlığı'),

('C009', 1, 'K009', 'P009',
DATEADD(DAY,-55,GETDATE()),
N'Pati yaralanması', N'Yumuşak doku hasarı'),

('C010', 1, 'K010', 'P010',
DATEADD(DAY,-50,GETDATE()),
N'Denge kaybı', N'Nörolojik bozukluk'),

('C011', 1, 'K001', 'P001',
DATEADD(DAY,-45,GETDATE()),
N'Kabuk yumuşaması', N'Kalsiyum eksikliği'),

('C012', 1, 'K002', 'P002',
DATEADD(DAY,-15,GETDATE()),
N'İştahsızlık', N'Diş problemi'),

('C013', 1, 'K003', 'P003',
DATEADD(DAY,-38,GETDATE()),
N'Tüy kaybı', N'Parazit enfeksiyonu'),

('C014', 1, 'K004', 'P004',
DATEADD(DAY,-30,GETDATE()),
N'Göz akıntısı', N'Göz enfeksiyonu'),

('C015', 1, 'K005', 'P005',
DATEADD(DAY,-28,GETDATE()),
N'Kusma', N'Gastrit'),

-- İkinci muayene kayıtları
('C001', 2, 'K001', 'P001',
DATEADD(DAY,-25,GETDATE()),
N'Rutin kontrol ve aşı', N'Sağlıklı'),

('C002', 2, 'K002', 'P002',
DATEADD(DAY,-22,GETDATE()),
N'Rutin kontrol ve aşı', N'Sağlıklı'),

('C003', 2, 'K003', 'P003',
DATEADD(DAY,-20,GETDATE()),
N'Deri kontrolü', N'İyileşme gözlendi'),

('C004', 2, 'K004', 'P004',
DATEADD(DAY,-18,GETDATE()),
N'Rutin kontrol ve aşı', N'Sağlıklı'),

('C005', 2, 'K005', 'P005',
DATEADD(DAY,-16,GETDATE()),
N'Sindirim kontrolü', N'İyileşme gözlendi'),

('C008', 2, 'K008', 'P008',
DATEADD(DAY,-14,GETDATE()),
N'Kalp kontrolü', N'Takip gerekli'),

('C009', 2, 'K009', 'P009',
DATEADD(DAY,-12,GETDATE()),
N'Rutin kontrol ve aşı', N'Sağlıklı'),

('C015', 2, 'K005', 'P005',
DATEADD(DAY,-10,GETDATE()),
N'Rutin kontrol ve aşı', N'Sağlıklı'),

-- Üçüncü muayene kayıtları
('C001', 3, 'K001', 'P001',
DATEADD(DAY,-5,GETDATE()),
N'Genel sağlık kontrolü', N'Sağlıklı'),

('C002', 3, 'K002', 'P002',
DATEADD(DAY,-3,GETDATE()),
N'Genel sağlık kontrolü', N'Sağlıklı');
GO

-- 14. ASI TABLOSU

INSERT INTO ASI
(cip_no, muayene_sira_no, asi_turu,
 asi_tarihi, seri_no, sonraki_asi_tarihi)
SELECT
    m.cip_no,
    m.muayene_sira_no,
    a.asi_turu,
    m.muayene_tarihi,
    a.seri_no,
    DATEADD(DAY, a.gun, CAST(GETDATE() AS DATE))
FROM MUAYENE m
INNER JOIN
(
    VALUES
    ('C001', 1, N'Karma Aşı', 'ASI001', 5),
    ('C002', 1, N'Kuduz Aşısı', 'ASI002', 10),
    ('C003', 1, N'Karma Aşı', 'ASI003', 15),
    ('C004', 1, N'Kuduz Aşısı', 'ASI004', 20),
    ('C005', 1, N'Miksomatozis Aşısı', 'ASI005', 25),
    ('C008', 1, N'Lösemi Aşısı', 'ASI006', 30),
    ('C009', 1, N'Karma Aşı', 'ASI007', 60),
    ('C014', 1, N'Tetanoz Aşısı', 'ASI008', 90),
    ('C015', 1, N'Kuduz Aşısı', 'ASI009', 120),
    ('C001', 2, N'Kuduz Aşısı', 'ASI010', 180),
    ('C002', 2, N'Karma Aşı', 'ASI011', 200),
    ('C003', 2, N'Lösemi Aşısı', 'ASI012', 150),
    ('C004', 2, N'Bordetella Aşısı', 'ASI013', 100),
    ('C015', 2, N'Karma Aşı', 'ASI014', 45),
    ('C001', 3, N'Lösemi Aşısı', 'ASI015', 365)
) AS a(cip_no, muayene_sira_no,
       asi_turu, seri_no, gun)
ON m.cip_no = a.cip_no
AND m.muayene_sira_no = a.muayene_sira_no;
GO

-- Aşı zamanı geçmiş kayıtlar

UPDATE ASI
SET sonraki_asi_tarihi =
    DATEADD(DAY, -5, CAST(GETDATE() AS DATE))
WHERE seri_no IN ('ASI007', 'ASI008', 'ASI009')
AND asi_tarihi <
    DATEADD(DAY, -5, CAST(GETDATE() AS DATE));
GO

-- 15. ILAC TABLOSU

INSERT INTO ILAC
(ilac_kodu, ilac_adi, etken_madde)
VALUES
('IL001', N'Synulox', N'Amoksisilin ve Klavulanik Asit'),
('IL002', N'Baytril', N'Enrofloksasin'),
('IL003', N'Metacam', N'Meloksikam'),
('IL004', N'Rimadyl', N'Karprofen'),
('IL005', N'Drontal', N'Praziquantel ve Pirantel'),
('IL006', N'Frontline', N'Fipronil'),
('IL007', N'Stronghold', N'Selamektin'),
('IL008', N'Convenia', N'Sefovesin'),
('IL009', N'Cerenia', N'Maropitant'),
('IL010', N'Apoquel', N'Oklasitinib'),
('IL011', N'Clavaseptin', N'Amoksisilin ve Klavulanik Asit'),
('IL012', N'Bravecto', N'Fluralaner'),
('IL013', N'Advantage', N'İmidakloprid'),
('IL014', N'Dexadreson', N'Deksametazon'),
('IL015', N'Onsior', N'Robenakoksib');
GO

-- 16. TEDAVI TABLOSU

INSERT INTO TEDAVI
(cip_no, muayene_sira_no, ilac_kodu,
 doz, kullanim_gun_sayisi)
VALUES

-- Birinci muayene tedavileri
('C001', 1, 'IL001', 2.50, 7),
('C001', 1, 'IL003', 1.00, 5),
('C002', 1, 'IL002', 3.00, 10),
('C002', 1, 'IL004', 2.00, 7),
('C003', 1, 'IL005', 1.50, 3),
('C004', 1, 'IL001', 2.00, 7),
('C004', 1, 'IL006', 1.00, 5),
('C005', 1, 'IL007', 0.50, 3),
('C006', 1, 'IL008', 0.25, 5),
('C007', 1, 'IL009', 0.50, 3),
('C008', 1, 'IL010', 1.50, 10),
('C008', 1, 'IL003', 1.00, 5),
('C009', 1, 'IL011', 2.50, 7),
('C010', 1, 'IL002', 0.75, 5),
('C011', 1, 'IL005', 1.00, 3),
('C012', 1, 'IL006', 0.50, 5),
('C013', 1, 'IL007', 0.25, 3),
('C014', 1, 'IL012', 5.00, 14),
('C014', 1, 'IL004', 3.00, 7),
('C015', 1, 'IL013', 1.50, 5),

-- İkinci muayene tedavileri
('C001', 2, 'IL002', 1.50, 5),
('C002', 2, 'IL003', 2.00, 7),
('C003', 2, 'IL001', 1.00, 10),
('C004', 2, 'IL005', 2.50, 3),
('C004', 2, 'IL009', 1.50, 5);
GO

-- 17. TETKIK_TURU TABLOSU

INSERT INTO TETKIK_TURU
(tetkik_tur_kodu, tetkik_tur_adi)
VALUES
('TT001', N'Tam Kan Sayımı'),
('TT002', N'Biyokimya Paneli'),
('TT003', N'İdrar Analizi'),
('TT004', N'Karaciğer Fonksiyon Testleri'),
('TT005', N'Böbrek Fonksiyon Testleri'),
('TT006', N'Tiroid Fonksiyon Testleri'),
('TT007', N'Elektrolit Paneli'),
('TT008', N'Kan Gazı Analizi'),
('TT009', N'Pıhtılaşma Testleri'),
('TT010', N'Lipit Paneli');
GO

-- 18. PARAMETRE TABLOSU

INSERT INTO PARAMETRE
(parametre_kodu, parametre_adi, olcum_birimi, tetkik_tur_kodu)
VALUES

-- Tam Kan Sayımı
('PR001', N'Hemoglobin', N'g/dL', 'TT001'),
('PR002', N'Hematokrit', N'%', 'TT001'),
('PR003', N'Lökosit', N'10^3/µL', 'TT001'),
('PR004', N'Eritrosit', N'10^6/µL', 'TT001'),
('PR005', N'Trombosit', N'10^3/µL', 'TT001'),

-- Biyokimya Paneli
('PR006', N'Glukoz', N'mg/dL', 'TT002'),
('PR007', N'Total Protein', N'g/dL', 'TT002'),
('PR008', N'Albümin', N'g/dL', 'TT002'),

-- İdrar Analizi
('PR009', N'İdrar pH', N'Birimsiz', 'TT003'),
('PR010', N'İdrar Özgül Ağırlığı', N'Birimsiz', 'TT003'),

-- Karaciğer Fonksiyon Testleri
('PR011', N'ALT', N'U/L', 'TT004'),
('PR012', N'AST', N'U/L', 'TT004'),
('PR013', N'ALP', N'U/L', 'TT004'),

-- Böbrek Fonksiyon Testleri
('PR014', N'Kreatinin', N'mg/dL', 'TT005'),
('PR015', N'Üre', N'mg/dL', 'TT005'),

-- Tiroid Fonksiyon Testleri
('PR016', N'Total T4', N'µg/dL', 'TT006'),
('PR017', N'TSH', N'ng/mL', 'TT006'),

-- Elektrolit Paneli
('PR018', N'Sodyum', N'mmol/L', 'TT007'),
('PR019', N'Potasyum', N'mmol/L', 'TT007'),
('PR020', N'Klorür', N'mmol/L', 'TT007'),

-- Kan Gazı Analizi
('PR021', N'Kan pH', N'Birimsiz', 'TT008'),
('PR022', N'Parsiyel Oksijen Basıncı', N'mmHg', 'TT008'),

-- Pıhtılaşma Testleri
('PR023', N'Protrombin Zamanı', N'saniye', 'TT009'),

-- Lipit Paneli
('PR024', N'Total Kolesterol', N'mg/dL', 'TT010'),
('PR025', N'Trigliserit', N'mg/dL', 'TT010');
GO

-- 19. REFERANS_ARALIGI TABLOSU

INSERT INTO REFERANS_ARALIGI
(parametre_kodu, tur_kodu, alt_sinir, ust_sinir)
VALUES

-- Kedi
('PR001', 'T001', 8.00, 15.00),
('PR002', 'T001', 24.00, 45.00),
('PR003', 'T001', 5.50, 19.50),
('PR004', 'T001', 5.00, 10.00),
('PR005', 'T001', 300.00, 800.00),
('PR006', 'T001', 70.00, 150.00),
('PR007', 'T001', 6.00, 8.00),
('PR008', 'T001', 2.50, 3.90),
('PR009', 'T001', 5.50, 7.50),
('PR010', 'T001', 1.03, 1.06),
('PR011', 'T001', 10.00, 100.00),
('PR012', 'T001', 10.00, 50.00),
('PR013', 'T001', 10.00, 90.00),
('PR014', 'T001', 0.80, 2.40),
('PR015', 'T001', 20.00, 65.00),

-- Köpek
('PR001', 'T002', 12.00, 18.00),
('PR002', 'T002', 37.00, 55.00),
('PR003', 'T002', 6.00, 17.00),
('PR004', 'T002', 5.50, 8.50),
('PR005', 'T002', 200.00, 500.00),
('PR006', 'T002', 75.00, 120.00),
('PR014', 'T002', 0.50, 1.50),
('PR015', 'T002', 15.00, 55.00),
('PR016', 'T002', 1.00, 4.00),
('PR017', 'T002', 0.01, 0.50),
('PR018', 'T002', 140.00, 155.00),
('PR019', 'T002', 3.50, 5.50),
('PR020', 'T002', 105.00, 120.00),
('PR021', 'T002', 7.35, 7.45),
('PR022', 'T002', 80.00, 100.00),
('PR023', 'T002', 6.00, 12.00),
('PR024', 'T002', 110.00, 320.00),
('PR025', 'T002', 20.00, 150.00),

-- Tavşan
('PR001', 'T003', 10.00, 17.00),
('PR006', 'T003', 75.00, 155.00),
('PR014', 'T003', 0.50, 2.50),

-- Muhabbet Kuşu
('PR001', 'T004', 10.00, 18.00),
('PR006', 'T004', 180.00, 350.00),

-- Hamster
('PR001', 'T005', 11.00, 17.00),
('PR006', 'T005', 60.00, 150.00),

-- Papağan
('PR001', 'T006', 11.00, 19.00),
('PR006', 'T006', 200.00, 400.00),

-- Kaplumbağa
('PR001', 'T007', 5.00, 12.00),
('PR006', 'T007', 50.00, 130.00),

-- Ginepig
('PR001', 'T008', 11.00, 16.00),
('PR006', 'T008', 60.00, 125.00),

-- Kanarya
('PR001', 'T009', 12.00, 20.00),
('PR006', 'T009', 200.00, 380.00),

-- At
('PR001', 'T010', 11.00, 19.00),
('PR006', 'T010', 65.00, 115.00);
GO

-- 20. TETKIK TABLOSU

INSERT INTO TETKIK
(tetkik_tarihi, tetkik_tur_kodu, cip_no, muayene_sira_no)
VALUES

-- Pamuk
('2026-08-21', 'TT001', 'C001', 1),
('2026-08-21', 'TT002', 'C001', 1),
('2026-08-21', 'TT004', 'C001', 1),
('2026-12-14', 'TT003', 'C001', 3),
('2026-12-14', 'TT005', 'C001', 3),

-- Max
('2026-08-31', 'TT001', 'C002', 1),
('2026-08-31', 'TT007', 'C002', 1),
('2026-12-16', 'TT006', 'C002', 3),
('2026-12-16', 'TT010', 'C002', 3),

-- Boncuk
('2026-11-14', 'TT001', 'C003', 1),
('2026-11-14', 'TT002', 'C003', 1),

-- Karabaş
('2026-09-15', 'TT001', 'C004', 1),
('2026-12-01', 'TT005', 'C004', 2),

-- Pofuduk
('2026-09-30', 'TT001', 'C005', 1),
('2026-09-30', 'TT002', 'C005', 1),
('2026-12-03', 'TT005', 'C005', 2),

-- Maviş
('2026-10-05', 'TT002', 'C006', 1),

-- Fındık
('2026-10-10', 'TT001', 'C007', 1),
('2026-10-10', 'TT002', 'C007', 1),

-- Luna
('2026-10-20', 'TT001', 'C008', 1),
('2026-10-20', 'TT002', 'C008', 1),
('2026-12-05', 'TT005', 'C008', 2),

-- Charlie
('2026-10-25', 'TT009', 'C009', 1),
('2026-10-25', 'TT008', 'C009', 1),

-- Rio
('2026-10-30', 'TT002', 'C010', 1),

-- Tosbik
('2026-11-04', 'TT002', 'C011', 1),

-- Tarçın
('2026-12-04', 'TT001', 'C012', 1),

-- Limon
('2026-11-11', 'TT001', 'C013', 1),

-- Şimşek
('2026-11-19', 'TT001', 'C014', 1),

-- Zeytin
('2026-11-21', 'TT002', 'C015', 1);
GO

-- EKSIK REFERANS ARALIKLARININ TAMAMLANMASI

USE VeterinerKlinigiDB;
GO

INSERT INTO REFERANS_ARALIGI
(tur_kodu, parametre_kodu, alt_sinir, ust_sinir)
VALUES

-- T003 - TAVSAN
('T003', 'PR002', 30.00, 50.00),
('T003', 'PR003', 5.00, 12.00),
('T003', 'PR004', 4.00, 8.00),
('T003', 'PR005', 250.00, 650.00),
('T003', 'PR007', 5.40, 7.50),
('T003', 'PR008', 2.50, 4.50),
('T003', 'PR015', 20.00, 60.00),

-- T004 - MUHABBET KUSU
('T004', 'PR007', 2.50, 5.00),
('T004', 'PR008', 1.00, 2.50),

-- T005 - HAMSTER
('T005', 'PR002', 35.00, 55.00),
('T005', 'PR003', 3.00, 11.00),
('T005', 'PR004', 5.00, 9.00),
('T005', 'PR005', 250.00, 700.00),
('T005', 'PR007', 5.00, 7.50),
('T005', 'PR008', 2.50, 4.50),

-- T006 - PAPAGAN
('T006', 'PR007', 3.00, 5.50),
('T006', 'PR008', 1.20, 3.00),

-- T007 - KAPLUMBAGA
('T007', 'PR007', 3.00, 7.00),
('T007', 'PR008', 1.00, 3.50),

-- T008 - GINEPIG
('T008', 'PR002', 30.00, 50.00),
('T008', 'PR003', 5.00, 15.00),
('T008', 'PR004', 4.00, 7.00),
('T008', 'PR005', 200.00, 600.00),

-- T009 - KANARYA
('T009', 'PR002', 35.00, 55.00),
('T009', 'PR003', 3.00, 12.00),
('T009', 'PR004', 2.50, 5.00),
('T009', 'PR005', 20.00, 50.00),

-- T010 - AT
('T010', 'PR002', 32.00, 52.00),
('T010', 'PR003', 5.00, 12.00),
('T010', 'PR004', 6.00, 12.00),
('T010', 'PR005', 100.00, 350.00);

GO

-- SONUC TABLOSUNA TETKIK SONUCLARININ EKLENMESI

USE VeterinerKlinigiDB;
GO

INSERT INTO SONUC
(
    tetkik_id,
    parametre_kodu,
    olculen_deger
)
SELECT
    T.tetkik_id,
    P.parametre_kodu,

    CAST(
        CASE
            -- NORMALIN ALTINDA
            WHEN (T.tetkik_id +
                  CAST(RIGHT(P.parametre_kodu,3) AS INT))
                  % 10 = 0
            THEN R.alt_sinir * 0.85

            -- NORMALIN USTUNDE
            WHEN (T.tetkik_id +
                  CAST(RIGHT(P.parametre_kodu,3) AS INT))
                  % 10 = 1
            THEN R.ust_sinir * 1.15

            -- NORMAL DEGERLER
            ELSE R.alt_sinir +
                (R.ust_sinir - R.alt_sinir) *
                (0.20 + (T.tetkik_id % 7) * 0.10)

        END AS DECIMAL(10,2)
    ) AS olculen_deger

FROM TETKIK T

INNER JOIN HAYVAN H
    ON T.cip_no = H.cip_no

INNER JOIN PARAMETRE P
    ON T.tetkik_tur_kodu = P.tetkik_tur_kodu

INNER JOIN REFERANS_ARALIGI R
    ON P.parametre_kodu = R.parametre_kodu
    AND H.tur_kodu = R.tur_kodu

WHERE NOT EXISTS
(
    SELECT 1
    FROM SONUC S
    WHERE S.tetkik_id = T.tetkik_id
    AND S.parametre_kodu = P.parametre_kodu
);
GO

-- =====================================================
-- SEVK TABLOSU VERI GIRISI
-- =====================================================

INSERT INTO SEVK
(
    cip_no,
    muayene_sira_no,
    gonderen_veteriner_sicil_no,
    alan_veteriner_sicil_no
)
VALUES
('C001', 1, 'P001', 'P005'),
('C002', 1, 'P002', 'P009'),
('C003', 1, 'P003', 'P006'),
('C004', 1, 'P004', 'P008'),
('C005', 1, 'P005', 'P001'),
('C008', 1, 'P008', 'P010'),
('C009', 1, 'P009', 'P002'),
('C010', 1, 'P010', 'P007'),
('C012', 1, 'P002', 'P004'),
('C013', 1, 'P003', 'P005');
GO

-- ============================================
-- 23. HIZMET TABLOSU VERI GIRISI
-- ============================================

INSERT INTO HIZMET
(
    hizmet_kodu,
    hizmet_adi,
    liste_fiyati
)
VALUES
('HZ001', N'Genel Muayene', 1350.00),
('HZ002', N'Kontrol Muayenesi', 700.00),
('HZ003', N'Acil Muayene', 2000.00),
('HZ004', N'Aşı Uygulaması', 950.00),
('HZ005', N'İç Parazit Uygulaması', 450.00),
('HZ006', N'Dış Parazit Uygulaması', 550.00),
('HZ007', N'Tam Kan Sayımı', 1100.00),
('HZ008', N'Biyokimya Tetkiki', 1500.00),
('HZ009', N'İdrar Analizi', 750.00),
('HZ010', N'Röntgen Çekimi', 1400.00),
('HZ011', N'Ultrasonografi', 1800.00),
('HZ012', N'Serum Uygulaması', 900.00),
('HZ013', N'Enjeksiyon Uygulaması', 350.00),
('HZ014', N'Yara Bakımı ve Pansuman', 650.00),
('HZ015', N'Cerrahi Müdahale', 4500.00),
('HZ016', N'Diş Bakımı ve Temizliği', 1600.00),
('HZ017', N'Deri ve Tüy Tedavisi', 950.00),
('HZ018', N'Göz Muayenesi', 1000.00),
('HZ019', N'Kardiyolojik Muayene', 2200.00),
('HZ020', N'Yatarak Tedavi', 2500.00);
GO

-- ==========================================
-- 24. FATURA TABLOSU VERI GIRISI
-- ==========================================

INSERT INTO FATURA
(
    tc_no,
    fatura_tarihi,
    odeme_durumu
)
SELECT
    s.tc_no,
    m.muayene_tarihi,
    CASE
        WHEN ROW_NUMBER() OVER
        (ORDER BY m.cip_no, m.muayene_sira_no) % 5 = 0
            THEN N'Ödenmedi'

        WHEN ROW_NUMBER() OVER
        (ORDER BY m.cip_no, m.muayene_sira_no) % 4 = 0
            THEN N'Kısmen Ödendi'

        ELSE N'Ödendi'
    END
FROM MUAYENE m
INNER JOIN SAHIPLIK s
    ON m.cip_no = s.cip_no
    AND m.muayene_tarihi >= s.baslangic_tarihi
    AND (
        s.bitis_tarihi IS NULL
        OR m.muayene_tarihi <= s.bitis_tarihi
    )
ORDER BY m.cip_no, m.muayene_sira_no;
GO

-- ==========================================
-- 25. FATURA_KALEMI TABLOSU VERI GIRISI
-- ==========================================

INSERT INTO FATURA_KALEMI
(fatura_no, hizmet_kodu, adet, birim_fiyat)
VALUES

-- FATURA 1 - ISTAHSIZLIK / GASTRIT
(1, 'HZ001', 1, 1200.00),
(1, 'HZ007', 1, 1100.00),
(1, 'HZ008', 1, 1500.00),
(1, 'HZ012', 1, 900.00),

-- FATURA 2 - RUTIN KONTROL VE ASI
(2, 'HZ002', 1, 600.00),
(2, 'HZ004', 1, 850.00),

-- FATURA 3 - GENEL SAGLIK KONTROLU
(3, 'HZ001', 1, 1200.00),

-- FATURA 4 - TOPALLAMA
(4, 'HZ001', 1, 1200.00),
(4, 'HZ010', 1, 1400.00),

-- FATURA 5 - RUTIN KONTROL VE ASI
(5, 'HZ002', 1, 600.00),
(5, 'HZ004', 1, 850.00),

-- FATURA 6 - GENEL SAGLIK KONTROLU
(6, 'HZ001', 1, 1200.00),

-- FATURA 7 - KASINTI / ALERJI
(7, 'HZ001', 1, 1200.00),
(7, 'HZ017', 1, 950.00),

-- FATURA 8 - DERI KONTROLU
(8, 'HZ002', 1, 600.00),

-- FATURA 9 - GOZ KIZARIKLIGI
(9, 'HZ018', 1, 1000.00),

-- FATURA 10 - RUTIN KONTROL VE ASI
(10, 'HZ002', 1, 600.00),
(10, 'HZ004', 1, 850.00),

-- FATURA 11 - SINDIRIM PROBLEMI
(11, 'HZ001', 1, 1200.00),
(11, 'HZ008', 1, 1500.00),
(11, 'HZ011', 1, 1800.00),

-- FATURA 12 - SINDIRIM KONTROLU
(12, 'HZ002', 1, 600.00),

-- FATURA 13 - TUY DOKULMESI
(13, 'HZ001', 1, 1200.00),
(13, 'HZ017', 1, 950.00),

-- FATURA 14 - HALSIZLIK
(14, 'HZ001', 1, 1200.00),
(14, 'HZ007', 1, 1100.00),
(14, 'HZ008', 1, 1500.00),

-- FATURA 15 - NEFES DARLIGI
(15, 'HZ003', 1, 2000.00),
(15, 'HZ019', 1, 2200.00),
(15, 'HZ010', 1, 1400.00),

-- FATURA 16 - KALP KONTROLU
(16, 'HZ002', 1, 600.00),
(16, 'HZ019', 1, 2200.00),

-- FATURA 17 - PATI YARALANMASI
(17, 'HZ001', 1, 1200.00),
(17, 'HZ014', 1, 650.00),

-- FATURA 18 - RUTIN KONTROL VE ASI
(18, 'HZ002', 1, 600.00),
(18, 'HZ004', 1, 850.00),

-- FATURA 19 - DENGE KAYBI
(19, 'HZ001', 1, 1200.00),
(19, 'HZ007', 1, 1100.00),
(19, 'HZ008', 1, 1500.00),

-- FATURA 20 - KABUK YUMUSAMASI
(20, 'HZ001', 1, 1200.00),
(20, 'HZ008', 1, 1500.00),

-- FATURA 21 - DIS PROBLEMI
(21, 'HZ001', 1, 1200.00),
(21, 'HZ016', 1, 1600.00),

-- FATURA 22 - TUY KAYBI
(22, 'HZ001', 1, 1200.00),
(22, 'HZ017', 1, 950.00),

-- FATURA 23 - GOZ AKINTISI
(23, 'HZ018', 1, 1000.00),

-- FATURA 24 - KUSMA / GASTRIT
(24, 'HZ001', 1, 1200.00),
(24, 'HZ007', 1, 1100.00),
(24, 'HZ012', 1, 900.00),

-- FATURA 25 - RUTIN KONTROL VE ASI
(25, 'HZ002', 1, 600.00),
(25, 'HZ004', 1, 850.00);
GO

