-- co2_events(intersection_id STRING, ppm DOUBLE, event_time TIMESTAMP(3))
SELECT
  intersection_id,
  WINDOW_START(w) AS w_start,
  WINDOW_END(w)   AS w_end,
  MAX(ppm)        AS max_ppm
FROM TABLE(
  TUMBLE(TABLE co2_events, DESCRIPTOR(event_time), INTERVAL '30' SECOND)
) GROUP BY intersection_id, w
HAVING MAX(ppm) > 1000;