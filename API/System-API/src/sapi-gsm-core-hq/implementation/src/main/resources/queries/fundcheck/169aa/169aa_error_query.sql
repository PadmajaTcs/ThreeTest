SELECT LISTAGG(p.TRANSACTION_ERROR,'|') transaction_error
FROM
(SELECT DISTINCT
        (ppa.segment1  ||' '||
        pt.task_number ||' '||
        gaa.award_number ||' '||
        pet.expenditure_type ||' '||
        haou.name ||' '||
        NVL (a.transaction_error, NVL (b.oga_error, b.ogl_error)))    TRANSACTION_ERROR
       FROM xxcust.xxfnt_funds_check a
       ,xxcust.xxfnt_packet_messages b
       ,apps.pa_projects_all ppa
       ,apps.pa_tasks pt
       ,apps.pa_expenditure_types pet
       ,apps.gms_awards_all gaa
       ,apps.hr_all_organization_units haou
  WHERE     a.transaction_status = 'E'
        AND a.packet_id = b.packet_id
        AND a.project_id = ppa.project_id
        AND a.task_id = pt.task_id
        AND a.award_id = gaa.award_id
        AND a.expenditure_type_id = pet.expenditure_type_id
        AND a.organization_id = haou.organization_id
        AND a.packet_id = :packetId) p