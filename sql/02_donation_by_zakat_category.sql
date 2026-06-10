/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Donation by Zakat Category
 * Author     : Renaldi
 *
 * Objective:
 * Break down total transactions and donation amount
 * by each zakat category to identify the most contributed types.
 *
 * Output:
 * One row per category showing nama_kategori,
 * jumlah_transaksi, and total_donasi, sorted by highest donation.
 *
 * Tables used : kategori_donasi, donasi
 */

SELECT
    kd.nama_kategori,
    COUNT(d.id)  AS jumlah_transaksi,
    SUM(d.jumlah) AS total_donasi
FROM kategori_donasi kd
JOIN donasi d
    ON kd.id = d.kategori_id
GROUP BY kd.id, kd.nama_kategori
ORDER BY SUM(d.jumlah) DESC;
