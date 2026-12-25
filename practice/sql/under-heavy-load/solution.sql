select node_id,hostname,cpu_pct
from infra_nodes
order by cpu_pct desc nulls last
limit 10
