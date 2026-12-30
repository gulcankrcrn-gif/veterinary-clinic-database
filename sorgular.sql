USE VeterinerKlinigiDB;
GO

-- 1. SORGU
-- Belirli bir klinikte son 3 ayda muayene edilen
-- hayvanlar ve muayene tarihindeki sahipleri

SELECT
    k.klinik_adi,
    h.cip_no,
    h.hayvan_adi,
    m.muayene_tarihi,
    s.sahip_adi
FROM MUAYENE m
INNER JOIN HAYVAN h
    ON m.cip_no = h.cip_no
INNER JOIN KLINIK k
    ON m.klinik_kodu = k.klinik_kodu
INNER JOIN SAHIPLIK sk
    ON h.cip_no = sk.cip_no
    AND m.muayene_tarihi >= sk.baslangic_tarihi
    AND (sk.bitis_tarihi IS NULL
         OR m.muayene_tarihi <= sk.bitis_tarihi)
INNER JOIN SAHIP s
    ON sk.tc_no = s.tc_no
WHERE m.klinik_kodu = 'K001'
    AND m.muayene_tarihi >= DATEADD(MONTH, -3, CAST(GETDATE() AS DATE))
    AND m.muayene_tarihi <= CAST(GETDATE() AS DATE)
ORDER BY m.muayene_tarihi DESC;
GO

-- 2. SORGU
-- Her klinik için son 6 aydaki muayene
-- sayılarının büyükten küçüğe sıralanması

SELECT
    k.klinik_kodu,
    k.klinik_adi,
    COUNT(m.muayene_sira_no) AS muayene_sayisi
FROM KLINIK k
LEFT JOIN MUAYENE m
    ON k.klinik_kodu = m.klinik_kodu
    AND m.muayene_tarihi >= DATEADD(MONTH, -6, CAST(GETDATE() AS DATE))
    AND m.muayene_tarihi <= CAST(GETDATE() AS DATE)
GROUP BY
    k.klinik_kodu,
    k.klinik_adi
ORDER BY muayene_sayisi DESC, k.klinik_kodu;
GO

-- 3. SORGU
-- Hiç aşı kaydı olmayan hayvanların listelenmesi

SELECT
    h.cip_no,
    h.hayvan_adi,
    ht.tur_adi,
    h.irk,
    h.dogum_tarihi
FROM HAYVAN h
INNER JOIN HAYVAN_TURU ht
    ON h.tur_kodu = ht.tur_kodu
WHERE NOT EXISTS (
    SELECT 1
    FROM ASI a
    WHERE a.cip_no = h.cip_no
)
ORDER BY h.cip_no;
GO

-- 4. SORGU
-- Önümüzdeki 30 gün içinde aşısı olan hayvanlar
-- ve güncel sahiplerinin telefonları

SELECT
    h.cip_no,
    h.hayvan_adi,
    a.asi_turu,
    a.sonraki_asi_tarihi,
    s.sahip_adi,
    st.sahip_telefonu
FROM ASI a
INNER JOIN HAYVAN h
    ON a.cip_no = h.cip_no
INNER JOIN SAHIPLIK sk
    ON h.cip_no = sk.cip_no
INNER JOIN SAHIP s
    ON sk.tc_no = s.tc_no
INNER JOIN SAHIP_TELEFON st
    ON s.tc_no = st.tc_no
WHERE a.sonraki_asi_tarihi
    BETWEEN CAST(GETDATE() AS DATE)
    AND DATEADD(DAY, 30, CAST(GETDATE() AS DATE))
    AND sk.baslangic_tarihi <= CAST(GETDATE() AS DATE)
    AND (sk.bitis_tarihi IS NULL
         OR sk.bitis_tarihi >= CAST(GETDATE() AS DATE))
ORDER BY a.sonraki_asi_tarihi ASC;
GO

-- 5. SORGU
-- Toplam fatura tutarı tüm sahiplerin
-- ortalamasının üzerinde olan sahipler

;WITH SahipToplamlari AS
(
    SELECT
        s.tc_no,
        s.sahip_adi,
        COALESCE(SUM(fk.adet * fk.birim_fiyat), 0)
            AS toplam_fatura_tutari
    FROM SAHIP s
    LEFT JOIN FATURA f
        ON s.tc_no = f.tc_no
    LEFT JOIN FATURA_KALEMI fk
        ON f.fatura_no = fk.fatura_no
    GROUP BY
        s.tc_no,
        s.sahip_adi
)
SELECT
    tc_no,
    sahip_adi,
    toplam_fatura_tutari,
    (SELECT CAST(AVG(toplam_fatura_tutari)
        AS DECIMAL(18,2))
     FROM SahipToplamlari) AS genel_ortalama
FROM SahipToplamlari
WHERE toplam_fatura_tutari >
    (SELECT AVG(toplam_fatura_tutari)
     FROM SahipToplamlari)
ORDER BY toplam_fatura_tutari DESC;
GO

-- 6. SORGU
-- Birim fiyatı güncel liste fiyatından
-- farklı olan fatura kalemleri

SELECT
    fk.fatura_no,
    fk.hizmet_kodu,
    h.hizmet_adi,
    fk.adet,
    fk.birim_fiyat,
    h.liste_fiyati,
    fk.birim_fiyat - h.liste_fiyati AS fiyat_farki
FROM FATURA_KALEMI fk
INNER JOIN HIZMET h
    ON fk.hizmet_kodu = h.hizmet_kodu
WHERE fk.birim_fiyat <> h.liste_fiyati
ORDER BY fk.fatura_no, fk.hizmet_kodu;
GO

-- 7. SORGU
-- En az iki farklı klinikte çalışmış veterinerler

SELECT
    v.sicil_no,
    p.ad_soyad,
    v.diploma_no,
    COUNT(DISTINCT c.klinik_kodu) AS klinik_sayisi
FROM VETERINER v
INNER JOIN PERSONEL p
    ON v.sicil_no = p.sicil_no
INNER JOIN CALISIR c
    ON v.sicil_no = c.sicil_no
WHERE c.baslangic_tarihi <= CAST(GETDATE() AS DATE)
GROUP BY
    v.sicil_no,
    p.ad_soyad,
    v.diploma_no
HAVING COUNT(DISTINCT c.klinik_kodu) >= 2
ORDER BY klinik_sayisi DESC, v.sicil_no;
GO

-- 8.1. KİŞİSEL EK GEREKSİNİM
-- Referans aralığı dışında kalan
-- laboratuvar tetkik sonuçları

SELECT
    h.cip_no,
    h.hayvan_adi,
    tt.tetkik_tur_adi,
    p.parametre_adi,
    s.olculen_deger,
    p.olcum_birimi,
    r.alt_sinir,
    r.ust_sinir,
    CASE
        WHEN s.olculen_deger < r.alt_sinir
            THEN N'Düşük'
        WHEN s.olculen_deger > r.ust_sinir
            THEN N'Yüksek'
    END AS sonuc_durumu
FROM SONUC s
INNER JOIN TETKIK t
    ON s.tetkik_id = t.tetkik_id
INNER JOIN HAYVAN h
    ON t.cip_no = h.cip_no
INNER JOIN TETKIK_TURU tt
    ON t.tetkik_tur_kodu = tt.tetkik_tur_kodu
INNER JOIN PARAMETRE p
    ON s.parametre_kodu = p.parametre_kodu
INNER JOIN REFERANS_ARALIGI r
    ON p.parametre_kodu = r.parametre_kodu
    AND h.tur_kodu = r.tur_kodu
WHERE s.olculen_deger < r.alt_sinir
    OR s.olculen_deger > r.ust_sinir
ORDER BY h.cip_no, p.parametre_adi;
GO

-- 8.2. KİŞİSEL EK GEREKSİNİM
-- Hayvanlara yapılan tetkik sayıları
-- ve son tetkik tarihlerinin listelenmesi

SELECT
    h.cip_no,
    h.hayvan_adi,
    ht.tur_adi,
    COUNT(t.tetkik_id) AS toplam_tetkik_sayisi,
    MAX(t.tetkik_tarihi) AS son_tetkik_tarihi
FROM HAYVAN h
INNER JOIN HAYVAN_TURU ht
    ON h.tur_kodu = ht.tur_kodu
LEFT JOIN TETKIK t
    ON h.cip_no = t.cip_no
GROUP BY
    h.cip_no,
    h.hayvan_adi,
    ht.tur_adi
ORDER BY
    toplam_tetkik_sayisi DESC,
    h.cip_no;
GO

-- 8.3. KİŞİSEL EK GEREKSİNİM
-- Laboratuvar tetkik sonuçlarının
-- değerlendirilmesi için VIEW oluşturulması

CREATE VIEW dbo.vw_TetkikSonuclari
AS
SELECT
    h.cip_no,
    h.hayvan_adi,
    t.tetkik_tarihi,
    tt.tetkik_tur_adi,
    p.parametre_adi,
    s.olculen_deger,
    p.olcum_birimi,
    r.alt_sinir,
    r.ust_sinir,
    CASE
        WHEN s.olculen_deger IS NULL
            THEN N'Ölçüm Yok'
        WHEN r.alt_sinir IS NULL
          OR r.ust_sinir IS NULL
            THEN N'Referans Yok'
        WHEN s.olculen_deger < r.alt_sinir
            THEN N'Düşük'
        WHEN s.olculen_deger > r.ust_sinir
            THEN N'Yüksek'
        ELSE N'Normal'
    END AS sonuc_durumu
FROM SONUC s
INNER JOIN TETKIK t
    ON s.tetkik_id = t.tetkik_id
INNER JOIN HAYVAN h
    ON t.cip_no = h.cip_no
INNER JOIN TETKIK_TURU tt
    ON t.tetkik_tur_kodu = tt.tetkik_tur_kodu
INNER JOIN PARAMETRE p
    ON s.parametre_kodu = p.parametre_kodu
LEFT JOIN REFERANS_ARALIGI r
    ON p.parametre_kodu = r.parametre_kodu
    AND h.tur_kodu = r.tur_kodu;
GO

-- Oluşturulan VIEW'in sorgulanması

SELECT *
FROM dbo.vw_TetkikSonuclari
ORDER BY cip_no, tetkik_tarihi;
GO

-- 6. GÖREV: TASARIM RAPORU
-- Sahiplik tarih çakışmasını engelleyen trigger
CREATE TRIGGER dbo.trg_SahiplikKontrol
ON dbo.SAHIPLIK
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
      IF EXISTS (
        SELECT 1
        FROM inserted i
        INNER JOIN dbo.SAHIPLIK s
            WITH (UPDLOCK, HOLDLOCK)
            ON i.cip_no = s.cip_no
            AND i.tc_no <> s.tc_no
        WHERE
            i.baslangic_tarihi <=
                ISNULL(s.bitis_tarihi, '99991231')
            AND s.baslangic_tarihi <=
                ISNULL(i.bitis_tarihi, '99991231')
    )
    BEGIN
        THROW 50001,
        N'Bir hayvan aynı tarih aralığında birden fazla sahibe sahip olamaz.',
        1;
    END;
END;
GO
