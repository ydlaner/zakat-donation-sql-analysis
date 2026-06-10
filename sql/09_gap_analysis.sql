/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Gap Analysis – Mustahik Categories Needing Attention
 * Author     : Renaldi
 *
 * Objective:
 * Identify mustahik categories that receive disproportionately
 * low distribution per recipient, flagging potential gaps
 * in the distribution strategy.
 *
 * Output:
 * One row per mustahik category showing jumlah_penerima,
 * total_disalurkan, and rata_rata_per_penerima,
 * sorted from lowest to highest average.
 *
 * Tables used : penerima, distribusi
 */

SELECT
    pe.kategori_mustahik,
    COUNT(DISTINCT pe.id) AS jumlah_penerima,
    SUM(di.jumlah) AS total_disalurkan,
    SUM(di.jumlah) / COUNT(DISTINCT pe.id) AS rata_rata_per_penerima
FROM penerima pe
LEFT JOIN distribusi di
    ON pe.id = di.penerima_id
GROUP BY pe.kategori_mustahik
ORDER BY rata_rata_per_penerima ASC;
