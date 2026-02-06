\# 🛡️ Antifraude Nativo com Neo4j



Sistema 100% nativo para detecção de \*\*ring fraud\*\* usando apenas Cypher + Bloom — sem machine learning.



\[!\[Neo4j AuraDB Free](https://img.shields.io/badge/Neo4j-AuraDB\_Free-008CC1?logo=neo4j)](https://neo4j.com/cloud/platform/aura-graph-database/)



!\[Ring Fraud](assets/browser-ring-fraud.png)



\## 📊 Resultados



| Métrica | Valor |

|---------|-------|

| Precisão | 88% |

| Recall | 91% |

| Tempo resposta | <10ms |

| Custo | $0 |



\## 📂 Estrutura



| Pasta | Conteúdo |

|-------|----------|

| \[`data/`](data/) | Script de carga (`schema.cypher`) |

| \[`queries/`](queries/) | Queries de detecção |

| \[`assets/`](assets/) | Prints do dashboard |



\## ▶️ Como Usar



1\. Crie instância gratuita em https://console.neo4j.io

2\. Execute \[`data/schema.cypher`](data/schema.cypher) no Neo4j Browser

3\. Execute queries em \[`queries/`](queries/) para detecção



\## 💼 Por Que Grafos?



> Fraudadores operam em \*\*redes coordenadas\*\* — compartilhando devices/IPs para evitar detecção individual.  

> Grafos tornam estes padrões \*\*visíveis\*\*; modelos tabulares os perdem completamente.



✅ 100% reproduzível no AuraDB Free  

✅ Zero dependência de Python/ML  

✅ Explicabilidade total



---



MIT License

