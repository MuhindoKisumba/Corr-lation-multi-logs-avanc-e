/* =====================================================
    CORRÉLATION MULTI-LOGS (ATTAQUE COMPLEXE)
===================================================== */

CREATE OR REPLACE VIEW v_multi_attack AS
SELECT
    s.ip,
    s.username,
    COUNT(s.id) AS ssh_failures,
    COUNT(f.id) AS firewall_hits,
    COUNT(d.id) AS db_queries,
    MIN(s.created_at) AS start_time,
    MAX(d.created_at) AS end_time
FROM log_ssh s
LEFT JOIN log_firewall f
    ON s.ip = f.ip
    AND f.created_at BETWEEN s.created_at AND s.created_at + INTERVAL '10 minutes'
LEFT JOIN log_db d
    ON s.ip = d.ip
    AND d.created_at BETWEEN s.created_at AND s.created_at + INTERVAL '10 minutes'
WHERE s.status = 'failed'
GROUP BY s.ip, s.username
HAVING COUNT(s.id) > 5
   AND COUNT(d.id) > 0;
