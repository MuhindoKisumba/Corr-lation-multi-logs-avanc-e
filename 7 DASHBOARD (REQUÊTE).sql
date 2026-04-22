SELECT
    ip,
    username,
    attack_score,
    ssh_failures,
    db_queries
FROM v_attack_score
ORDER BY attack_score DESC;
