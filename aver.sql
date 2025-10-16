-- Партиційовані дані: parquet.`/data/noise_events/` з колонкою dt (yyyy-MM-dd)
SELECT
  district_id,
  AVG(noise_db) AS avg_noise_db
FROM parquet.`/data/noise_events/`
WHERE dt BETWEEN '2025-09-01' AND '2025-09-30'
GROUP BY district_id;