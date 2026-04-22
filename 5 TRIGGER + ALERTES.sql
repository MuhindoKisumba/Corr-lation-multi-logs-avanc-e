/* =====================================================
    ALERTES TEMPS RÉEL
===================================================== */

CREATE OR REPLACE FUNCTION notify_multi_attack()
RETURNS VOID AS $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN SELECT * FROM v_critical_attacks LOOP
        PERFORM pg_notify(
            'multi_attack',
            rec.ip || ',' || rec.username || ',' || rec.attack_score
        );
    END LOOP;
END;
$$ LANGUAGE plpgsql;
