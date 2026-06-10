/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Executive Report – Category Contribution Summary
 * Author     : Renaldi
 *
 * Objective:
 * Produce an executive-level summary showing each donation category's
 * contribution percentage to total donations, along with a strategic
 * classification (Pendukung, Signifikan, or Utama).
 *
 * Output:
 * One row per category showing nama_kategori, jumlah_transaksi,
 * total_donasi, persentase_kontribusi, and klasifikasi.
 *
 * Tables used : donasi, kategori_donasi
 */

WITH CTE_DataDonasi AS
(
    SELECT
        kd.nama_kategori,
        COUNT(d.id) AS jumlah_transaksi,
        SUM(d.jumlah) AS total_donasi
    FROM donasi d
    JOIN kategori_donasi kd
        ON d.kategori_id = kd.id
    GROUP BY kd.nama_kategori
),
CTE_KontribusiPerKategori AS
(
    SELECT
        nama_kategori,
        jumlah_transaksi,
        total_donasi,
        ROUND(total_donasi * 100.0 / SUM(total_donasi) OVER (), 2) AS persentase_kontribusi
    FROM CTE_DataDonasi
)
SELECT
    nama_kategori,
    jumlah_transaksi,
    total_donasi,
    persentase_kontribusi,
    CASE
        WHEN persentase_kontribusi < 15.00 THEN 'Pendukung'
        WHEN persentase_kontribusi >= 15.00 AND persentase_kontribusi <= 29.99 THEN 'Signifikan'
        WHEN persentase_kontribusi >= 30.00 THEN 'Utama'
    END AS klasifikasi
FROM CTE_KontribusiPerKategori;
