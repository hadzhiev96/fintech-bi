-- Fails (returns rows) for any card whose expiry flags contradict its
-- expiry date: active but already past expiry, or expired while its expiry
-- date is still ahead. The as-of date is recomputed from the raw sources so
-- this checks dim_card's logic rather than repeating it.

WITH as_of AS (
    SELECT MAX(d.date) AS as_of_date
    FROM {{ source('fintech', 'fact_transactions') }} AS t
    INNER JOIN {{ source('fintech', 'dim_date') }} AS d
        ON t.date_key = d.date_key
)

SELECT
    c.card_key,
    c.expiry_date,
    a.as_of_date,
    c.is_expired,
    c.is_active_card
FROM {{ ref('dim_card') }} AS c
CROSS JOIN as_of AS a
WHERE
    (c.is_active_card AND c.expiry_date < a.as_of_date)
    OR (c.is_expired AND c.expiry_date >= a.as_of_date)
    OR (NOT c.is_expired AND c.expiry_date < a.as_of_date)
