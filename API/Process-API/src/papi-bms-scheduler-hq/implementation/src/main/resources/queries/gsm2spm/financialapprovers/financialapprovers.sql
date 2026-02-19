SELECT DISTINCT
   doa.doa_id,
   :xCorrelationId as X_CORRELATION_ID,
   doa.entity_id,
   (
      SELECT
         haou.name 
      FROM
         apps.hr_all_organization_units haou 
      WHERE
         haou.organization_id = doa.entity_id 
   )
   entity_name,
   doa.major_office_id,
   nvl( ( 
   SELECT
      haou.name 
   FROM
      apps.hr_all_organization_units haou 
   WHERE
      haou.organization_id = doa.major_office_id ), 'All' ) major_office_name,
      doa.person_id,
      per.full_name,
      per.employee_number,
      doa.role_id,
      (
         SELECT
            meaning 
         FROM
            apps.pa_project_role_types_v 
         WHERE
            project_role_id = doa.role_id 
      )
      role_name,
      doa.from_date,
      doa.to_date,
      doa.status,
      doa.invalidate_flag,
      doa.org_id,
      (
         SELECT
            name 
         FROM
            apps.hr_all_organization_units 
         WHERE
            organization_id = doa.org_id 
      )
      org_name,
      doa.LAST_UPDATE_DATE 
   FROM
      apps.xxfnt_delg_of_authority doa,
      apps.per_all_people_f per 
   WHERE
      doa.person_id = per.person_id 
      AND sysdate BETWEEN nvl(per.effective_start_date, sysdate) AND nvl(per.effective_end_date, sysdate) 
      AND sysdate BETWEEN nvl(doa.FROM_DATE, sysdate) AND nvl(doa.TO_DATE, sysdate)
--      AND doa.person_id = 4213 -- TBD
--	  AND ROWNUM <= 1 -- TBD