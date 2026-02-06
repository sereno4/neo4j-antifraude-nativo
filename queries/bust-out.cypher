// DETECÇÃO DE BUST-OUT (requer transações)
MATCH (u:User {account_age_days: 30})
RETURN u.user_id AS usuario, "⚠️ Conta nova - monitorar atividade" AS alerta
LIMIT 5;