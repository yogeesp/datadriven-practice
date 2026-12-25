SELECT
 100.0* SUM(
    CASE
      WHEN expires IS NULL THEN 1.00
      ELSE 0.00
    END
  )/count(*) perceptual_pct
from api_tokens
