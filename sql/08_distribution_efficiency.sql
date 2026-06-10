/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Donation Distribution Efficiency
 * Author     : Renaldi
 *
 * Objective:
 * Calculate what percentage of total donations collected
 * has been successfully distributed to recipients.
 *
 * Output:
 * A single row showing total_donasi, total_distribusi,
 * and persentase_tersalurkan.
 *
 * Tables used : donasi, distribusi
 */

WITH CTE_TotalDonasi AS
(
    SELECT SUM(jumlah) AS total_donasi
    FROM donasi
),
CTE_TotalDistribusi AS
(
    SELECT SUM(jumlah) AS total_distribusi
    FROM distribusi
)
SELECT
    ctd.total_donasi,
    ctdi.total_distribusi,
    ROUND((ctdi.total_distribusi * 100.0) / ctd.total_donasi, 2) AS persentase_tersalurkan
FROM CTE_TotalDonasi ctd
CROSS JOIN CTE_TotalDistribusi ctdi;
