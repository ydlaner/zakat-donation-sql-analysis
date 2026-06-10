/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Donor Segmentation by Contribution Tier
 * Author     : Renaldi
 *
 * Objective:
 * Segment donors into Bronze, Silver, Gold, and Platinum tiers
 * based on their total donation amount during Ramadan.
 *
 * Output:
 * One row per donor showing nama, kota, total_donasi, and tier,
 * sorted by highest total donation.
 *
 * Tables used : donatur, donasi
 */

WITH CTE_DataDonatur AS
(
    SELECT
        d1.nama,
        d1.kota,
        SUM(d2.jumlah) AS total_donasi
    FROM donatur d1
    JOIN donasi d2
        ON d1.id = d2.donatur_id
    GROUP BY d1.id, d1.nama, d1.kota
)
SELECT
    nama,
    kota,
    total_donasi,
    CASE
        WHEN total_donasi < 500000                            THEN 'Bronze'
        WHEN total_donasi >= 500000  AND total_donasi <= 1999999 THEN 'Silver'
        WHEN total_donasi >= 2000000 AND total_donasi <= 4999999 THEN 'Gold'
        ELSE 'Platinum'
    END AS tier
FROM CTE_DataDonatur
ORDER BY total_donasi DESC;
