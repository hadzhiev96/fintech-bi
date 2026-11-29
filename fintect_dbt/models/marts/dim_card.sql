WITH cards AS (
    SELECT * FROM {{ ref('stg_cards') }}
),

-- The as-of date is the latest day with transactions, not the wall clock,
-- so expiry only moves when new data is loaded.
as_of AS (
    SELECT MAX(d.transaction_date) AS as_of_date
    FROM {{ ref('stg_transactions') }} AS t
    INNER JOIN {{ ref('stg_dates') }} AS d
        ON t.date_key = d.date_key
),

final AS (
    SELECT
        c.card_key,
        c.card_type,
        c.card_network,
        c.currency,
        c.card_status,
        c.date_issued,
        c.expiry_date,
        c.expiry_date < a.as_of_date AS is_expired,
        c.card_status = 'active'
        AND c.date_issued <= a.as_of_date
        AND c.expiry_date >= a.as_of_date AS is_active_card
    FROM cards AS c
    CROSS JOIN as_of AS a
)

SELECT * FROM final
