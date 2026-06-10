/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Distribution by Mustahik Category
 * Author     : Renaldi
 *
 * Objective:
 * Summarize how donations were distributed across
 * each mustahik (recipient) category.
 *
 * Output:
 * One row per mustahik category showing kategori_mustahik,
 * jumlah_penyaluran, and total_disalurkan.
 *
 * Tables used : penerima, distribusi
 */

SELECT
    pe.kategori_mustahik,
    COUNT(di.id)   AS jumlah_penyaluran,
    SUM(di.jumlah) AS total_disalurkan
FROM penerima pe
JOIN distribusi di
    ON pe.id = di.penerima_id
GROUP BY pe.kategori_mustahik;
