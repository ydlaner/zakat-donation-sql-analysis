/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Top Donor Ranking by City
 * Author     : Renaldi
 *
 * Objective:
 * Rank donors within each city based on their total donation amount
 * to identify the most generous donors per region.
 *
 * Output:
 * One row per donor showing nama, kota, total_donasi,
 * and ranking_kota (ranked within each city).
 *
 * Tables used : donatur, donasi
 */

SELECT
    nama,
    kota,
    total_donasi,
    DENSE_RANK() OVER (PARTITION BY kota ORDER BY total_donasi DESC) AS ranking_kota
FROM (
    SELECT
        don1.nama,
        don1.kota,
        SUM(don2.jumlah) AS total_donasi
    FROM donatur don1
    JOIN donasi don2
        ON don1.id = don2.donatur_id
    GROUP BY don1.id, don1.nama, don1.kota
) AS data_donatur;
