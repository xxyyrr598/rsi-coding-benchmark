#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH artist_sales AS (
  SELECT ar.ArtistId AS artist_id, ar.Name AS artist_name,
         SUM(ii.UnitPrice * ii.Quantity) AS sales
  FROM invoice_items ii
  JOIN tracks t ON t.TrackId = ii.TrackId
  JOIN albums al ON al.AlbumId = t.AlbumId
  JOIN artists ar ON ar.ArtistId = al.ArtistId
  GROUP BY 1, 2
), top_artist AS (
  SELECT artist_id FROM artist_sales ORDER BY sales DESC, artist_name ASC LIMIT 1
), bottom_artist AS (
  SELECT artist_id FROM artist_sales ORDER BY sales ASC, artist_name ASC LIMIT 1
), spending AS (
  SELECT CASE WHEN al.ArtistId = (SELECT artist_id FROM top_artist) THEN 'top'
              WHEN al.ArtistId = (SELECT artist_id FROM bottom_artist) THEN 'bottom' END AS role,
         i.CustomerId AS customer_id,
         SUM(ii.UnitPrice * ii.Quantity) AS spent
  FROM invoice_items ii
  JOIN invoices i ON i.InvoiceId = ii.InvoiceId
  JOIN tracks t ON t.TrackId = ii.TrackId
  JOIN albums al ON al.AlbumId = t.AlbumId
  WHERE al.ArtistId IN (SELECT artist_id FROM top_artist)
     OR al.ArtistId IN (SELECT artist_id FROM bottom_artist)
  GROUP BY 1, 2
)
SELECT ABS(
         AVG(CASE WHEN role = 'top' THEN spent END)
       - AVG(CASE WHEN role = 'bottom' THEN spent END)
       ) AS average_spending_difference
FROM spending;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
