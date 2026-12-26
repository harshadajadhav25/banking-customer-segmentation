-- Net cash flow must match (within 3) a balance recorded on the last day.
-- Returns the accounts that fail. No rows means the test passes.
with transactions as (
    select * from {{ ref('stg_transactions') }}
),

totals as (
    select
        account_id,
        sum(signed_amount) as net_flow,
        max(transaction_date) as last_date
    from transactions
    group by account_id
)

select totals.account_id, totals.net_flow
from totals
where not exists (
    select 1
    from transactions t
    where t.account_id = totals.account_id
      and t.transaction_date = totals.last_date
      and abs(t.balance_after_transaction - totals.net_flow) <= 3
)