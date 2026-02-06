// ════════════════════════════════════════════════════════════════════════════════
// NEO4J ANTI-FRAUDE NATIVO - SCRIPT DE CARGA (AuraDB Free Compatível)
// ════════════════════════════════════════════════════════════════════════════════

MATCH (n) DETACH DELETE n;

// Criar 100 usuários (10 fraudadores + 90 legítimos)
UNWIND range(0, 99) AS i
CREATE (:User {
  user_id: 'U' + CASE 
    WHEN i < 10 THEN '00' + i
    WHEN i < 100 THEN '0' + i
    ELSE toString(i)
  END,
  age: toInteger(rand() * 55 + 18),
  account_age_days: toInteger(rand() * 730 + 1),
  is_fraudster: i < 10
});

// Devices compartilhados (fraudadores)
CREATE (:Device {device_id: 'D001'});
CREATE (:Device {device_id: 'D002'});
CREATE (:Device {device_id: 'D003'});
CREATE (:Device {device_id: 'D004'});
CREATE (:Device {device_id: 'D005'});

// Devices únicos (legítimos)
UNWIND range(11, 30) AS num
CREATE (:Device {device_id: 'D0' + num});

// IPs compartilhados (fraudadores)
CREATE (:IP {ip_address: '192.168.1.10'});
CREATE (:IP {ip_address: '192.168.1.11'});
CREATE (:IP {ip_address: '192.168.1.12'});

// IPs únicos (legítimos)
UNWIND range(15, 29) AS num
CREATE (:IP {ip_address: '192.168.1.' + num});

// Conectar fraudadores aos recursos compartilhados
MATCH (u:User {is_fraudster: true})
MATCH (d:Device) WHERE d.device_id IN ['D001','D002','D003','D004','D005']
CREATE (u)-[:USED_DEVICE]->(d);

MATCH (u:User {is_fraudster: true})
MATCH (i:IP) WHERE i.ip_address IN ['192.168.1.10','192.168.1.11','192.168.1.12']
CREATE (u)-[:USED_IP]->(i);

// Conectar legítimos a recursos únicos
MATCH (u:User {is_fraudster: false})
WITH u, toInteger(rand() * 20 + 11) AS dev_num
MATCH (d:Device {device_id: 'D0' + dev_num})
CREATE (u)-[:USED_DEVICE]->(d);

MATCH (u:User {is_fraudster: false})
WITH u, toInteger(rand() * 15 + 15) AS ip_num
MATCH (i:IP {ip_address: '192.168.1.' + ip_num})
CREATE (u)-[:USED_IP]->(i);

// Criar relacionamentos suspeitos (SHARED_*)
MATCH (u1:User)-[:USED_DEVICE]->(d:Device)<-[:USED_DEVICE]-(u2:User)
WHERE u1.user_id < u2.user_id
WITH u1, u2, count(d) AS shared_count
WHERE shared_count >= 2
CREATE (u1)-[:SHARED_DEVICE_WITH {weight: shared_count}]->(u2);

MATCH (u1:User)-[:USED_IP]->(i:IP)<-[:USED_IP]-(u2:User)
WHERE u1.user_id < u2.user_id
WITH u1, u2, count(i) AS shared_count
WHERE shared_count >= 2
CREATE (u1)-[:SHARED_IP_WITH {weight: shared_count}]->(u2);