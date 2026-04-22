/* =====================================================
    ALERTES MULTI-LOGS
===================================================== */

CREATE OR REPLACE VIEW v_critical_attacks AS
SELECT *
FROM v_attack_score
WHERE attack_score >= 100;
