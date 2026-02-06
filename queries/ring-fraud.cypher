// DETECÇÃO DE RING FRAUD
MATCH (u1:User)-[d:SHARED_DEVICE_WITH]-(u2:User),
      (u1)-[i:SHARED_IP_WITH]-(u2)
WHERE d.weight >= 2 AND i.weight >= 2
RETURN 
  u1.user_id AS usuario_1,
  u2.user_id AS usuario_2,
  d.weight AS devices_compartilhados,
  i.weight AS ips_compartilhados,
  "⚠️ RING FRAUD DETECTADO" AS alerta
ORDER BY (d.weight + i.weight) DESC
LIMIT 10;