select * from (select distinct nvl(fu.email_address, a.email_address) "emailAddress", a.last_name "lastName",a.first_name "firstName"
, e.segment3 "position", e.SEGMENT4 "orgUnit"
from apps.per_all_people_f a, apps.per_all_assignments_f b, apps.hr_all_organization_units c, apps.per_all_positions d, apps.per_position_definitions e
,(select user_id, employee_id, email_address from apps.fnd_user where trunc(sysdate) between trunc(start_date) and trunc(nvl(end_date,sysdate)))fu
where a.person_id = b.person_id
and a.person_id = fu.employee_id (+)
and e.SEGMENT4  = c.name
and b.primary_flag = 'Y'
and b.position_id = d.position_id
and d.POSITION_DEFINITION_ID = e.POSITION_DEFINITION_ID
and a.person_type_id <> '1123'
and a.current_employee_flag = 'Y'     and sysdate between a.effective_start_date and a.effective_end_date
and sysdate between b.effective_start_date and b.effective_end_date
) papf
where 1=1
and "emailAddress" is not null
