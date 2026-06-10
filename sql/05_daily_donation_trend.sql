/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Daily Donation Trend with Running Total
 * Author     : Renaldi
 *
 * Objective:
 * Track daily donation amounts throughout Ramadan and calculate
 * a running cumulative total to observe donation momentum over time.
 *
 * Output:
 * One row per day showing tanggal, donasi_harian,
 * and kumulatif (running total), sorted chronologically.
 *
 * Tables used : donasi
 */

SELECT
    tanggal,
    donasi_harian,
    SUM(donasi_harian) OVER (ORDER BY tanggal) AS kumulatif
FROM (
    SELECT
        tanggal,
        SUM(jumlah) AS donasi_harian
    FROM donasi
    GROUP BY tanggal
) AS data_donasi;
