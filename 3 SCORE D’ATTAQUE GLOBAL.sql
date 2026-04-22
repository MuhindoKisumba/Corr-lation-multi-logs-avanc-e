/* =====================================================
    SCORE GLOBAL D’ATTAQUE
===================================================== */

CREATE OR REPLACE VIEW v_attack_score AS
SELECT
    ip,
    username,
    ssh_failures,
    firewall_hits,
    db_queries,
    (ssh_failures * 10 + firewall_hits * 5 + db_queries * 20) AS attack_score
FROM v_multi_attack;
