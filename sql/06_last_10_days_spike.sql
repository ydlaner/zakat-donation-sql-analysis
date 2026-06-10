/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Donation Spike – Last 10 Days vs Prior Period
 * Author     : Renaldi
 *
 * Objective:
 * Compare donation volume and average transaction value between
 * the last 10 days of Ramadan and the period before it,
 * to quantify the end-of-Ramadan donation spike.
 *
 * Output:
 * Two rows (one per periode) showing jumlah_transaksi,
 * total_donasi, and rata_rata_donasi per period.
 *
 * Tables used : donasi
 */

SELECT
    CASE
        WHEN tanggal >= '2025-03-21' THEN '10 Hari Terakhir'
        ELSE 'Sebelumnya'
    END AS periode,
    COUNT(id) AS jumlah_transaksi,
    SUM(jumlah) AS total_donasi,
    ROUND(AVG(jumlah), 0) AS rata_rata_donasi
FROM donasi
GROUP BY periode;
