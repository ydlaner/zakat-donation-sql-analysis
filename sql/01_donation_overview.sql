/*
 * Project    : Zakat Donation Analysis – Ramadan 1446H
 * Task       : Donation Overview
 * Author     : Renaldi
 *
 * Objective:
 * Count the total number of unique donors, total transactions,
 * and total donation amount collected during Ramadan.
 *
 * Output:
 * A single summary row containing total_donatur,
 * total_transaksi, and total_donasi for Ramadan 1446H.
 *
 * Tables used : donatur, donasi
 */

SELECT
    (SELECT COUNT(id) FROM donatur) AS total_donatur,
    (SELECT COUNT(id) FROM donasi)  AS total_transaksi,
    (SELECT SUM(jumlah) FROM donasi) AS total_donasi;
