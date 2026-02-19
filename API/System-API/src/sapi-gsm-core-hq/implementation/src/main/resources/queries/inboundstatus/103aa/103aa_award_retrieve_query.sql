SELECT 
    t1.status_flag,
    t1.cem_interface_id,
    t1.award_id,
    gaa.award_number,
    NULL payment_term_id
FROM 
    xxwho_cem_award_creation_stg t1
LEFT JOIN 
    apps.gms_awards_all gaa ON t1.award_id = gaa.award_id
WHERE 
    t1.cem_interface_id = :batchId
UNION ALL
SELECT 
    t2.status_flag,
    t2.cem_interface_id,
    NULL AS award_id,
    NULL AS award_number,
    t2.payment_term_id AS payment_term_id
FROM 
    xxwho_cem_award_pay_term_stg t2
WHERE 
    t2.cem_interface_id = :batchId