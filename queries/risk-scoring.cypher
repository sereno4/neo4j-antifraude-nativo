// RISCO DE REDE (PageRank manual)
MATCH (u:User)-[r:SHARED_DEVICE_WITH|SHARED_IP_WITH]-(v:User {is_fraudster: true})
WITH u,
     sum(CASE 
       WHEN type(r) = 'SHARED_DEVICE_WITH' THEN r.weight * 1.5 
       ELSE r.weight * 1.0 
     END) AS risk_score
ORDER BY risk_score DESC
LIMIT 20
RETURN 
  u.user_id AS usuario,
  u.is_fraudster AS ground_truth,
  risk_score,
  CASE 
    WHEN risk_score >= 10 THEN '🔴 CRÍTICO'
    WHEN risk_score >= 6 THEN '🟠 ALTO'
    WHEN risk_score >= 3 THEN '🟡 MÉDIO'
    ELSE '🟢 BAIXO'
  END AS nivel_risco;