SELECT
   :xCorrelationId as X_CORRELATION_ID,
   wppl.biennium,
   wppl.position_plan_line_id,
   wppl.plan_pos_number position_number,
   wppl.plan_prop_pos_team,
   wppl.plan_prop_pos_title,
   (
      SELECT
         ffv.flex_value_id 
      FROM
         apps.fnd_flex_values ffv,
         apps.fnd_flex_value_sets ffvs 
      WHERE
         ffvs.flex_value_set_name = 'XXWHO_HRM_POSITION_TITLE' 
         AND ffv.flex_value_set_id = ffvs.flex_value_set_id 
         AND ffv.enabled_flag = 'Y' 
         AND ffv.flex_value = wppl.plan_prop_pos_title 
   )
   position_title_id,
   hou.organization_id,
   hou.name bc_org_name,
   hou.attribute4 org_code,
   substr(hou.attribute4, 1, 2) mo,
   wppl.parent_position_id,
   (
      SELECT DISTINCT
         substr(name, 4, 6) 
      FROM
         apps.hr_all_positions_f 
      WHERE
         position_id = wppl.parent_position_id 
   )
   parent_position_number,
   wppl.plan_prop_pos_grade,
   (
      SELECT
         name 
      FROM
         apps.per_grades 
      WHERE
         sysdate BETWEEN date_from AND nvl(date_to, '31-DEC-4712') 
         AND grade_id = wppl.plan_prop_pos_grade 
   )
   grade_name,
   wppl.plan_prop_pos_duty_station,
   (
      select
         value 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'DUTY_STATION_CODE' 
         and ROW_LOW_RANGE_OR_NAME = wppl.plan_prop_pos_duty_station 
   )
   duty_station_code,
   (
      Select
         user_table_id 
      from
         apps.pay_user_tables 
      where
         user_table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
   )
   user_table_id,
   (
      SELECT
         purf.user_row_id 
      FROM
         apps.pay_user_tables put,
         apps.pay_user_rows_f purf 
      WHERE
         put.user_table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND purf.user_table_id = put.user_table_id 
         AND sysdate BETWEEN purf.effective_start_date AND purf.effective_end_date 
         AND purf.ROW_LOW_RANGE_OR_NAME = wppl.plan_prop_pos_duty_station 
   )
   user_row_id,
   wppl.plan_prop_pos_fte,
   wppl.plan_prop_pos_planning_notes,
   decode(pas1.full_name, NULL, wppl.position_status, 'O') position_status_code,
   (
      SELECT
         hl.meaning 
      FROM
         apps.hr_lookups hl 
      WHERE
         hl.lookup_type = 'XXWHO_POS_OCCUPATION_STATUS' 
         AND hl.lookup_code in 
         (
            decode(pas1.full_name, NULL, wppl.position_status, 'O') 
         )
         AND sysdate BETWEEN NVL (hl.start_date_active, '07-APR-1948') AND NVL (hl.end_date_active, '31-DEC-4712') 
         AND hl.enabled_flag = 'Y' 
   )
   position_status,
   pas1.full_name staff_name,
   pas1.person_id,
   pas1.employee_number,
   pas1.assignment_id,
   pas1.ass_attribute1 contract_type,
   wppl.plan_prop_pos_nature,
   wppl.plan_func_duration_months,
   wppl.plan_prop_pos_duration_months,
   wppl.plan_prop_pos_cost_st_date,
   wppl.plan_implementation_date,
   wppl.owning_pjm_project_id,
   (
      SELECT DISTINCT
         project_number 
      FROM
         apps.xxwp_projects_all 
      WHERE
         pjm_project_id = wppl.owning_pjm_project_id 
   )
   owning_project,
   wppl.plan_pos_planning_status plan_pos_planning_status_code,
   (
      SELECT
         hl.meaning 
      FROM
         apps.hr_lookups hl 
      WHERE
         hl.lookup_type = 'XXWHO_HRM_POS_PLAN_STATUS' 
         AND hl.lookup_code = wppl.plan_pos_planning_status 
         AND sysdate BETWEEN NVL (hl.start_date_active, '07-APR-1948') AND NVL (hl.end_date_active, '31-DEC-4712') 
         AND hl.enabled_flag = 'Y' 
   )
   plan_pos_planning_status,
   wppl.plan_prop_pos_standard_cost,
   wppl.plan_prop_pos_planned_cost,
   ROUND(( (nvl(wppl.plan_prop_pos_planned_cost,wppl.plan_prop_pos_standard_cost)/wppl.plan_prop_pos_duration_months)/30),2) day_rate,
   wppl.current_position_id,
   hou.business_group_id,
   wppl.in_service_flag in_service_flag,
   wppl.abolish_flag abolish_flag,
   xtam.pjm_project_id,
   xtam.pjm_task_id,
   xtam.proposed_award_id,
   xtam.actual_award_id,
   xtam.plan_t_a_mapping_start_date,
   xtam.plan_t_a_mapping_end_date,
   xtam.plan_t_a_mapping_costed_amt,
   xtam.distribution_percentage,
   xtam.plan_t_a_mapping_status,
   xtam.latest_version_flag,
   (
      select distinct
         POSITION_TYPE 
      from
         apps.hr_all_positions_f 
      where
         POSITION_ID = wppl.current_position_id 
         and SYSDATE BETWEEN NVL(effective_start_date, SYSDATE) AND NVL(effective_end_date, SYSDATE) 
   )
   POSITION_TYPE,
   wppl.LAST_UPDATE_DATE,
   wppl.LAST_UPDATED_BY,
   wppl.CREATED_BY,
   wppl.CREATION_DATE 
FROM
   apps.xxhr_wp_pos_list wppl,
   apps.xxhr_task_award_map xtam,
   apps.hr_all_organization_units hou,
   (
      SELECT
         per.full_name,
         per.person_id,
         per.employee_number,
         pas.assignment_id,
         pas.ass_attribute1,
         pas.position_id 
      FROM
         apps.per_all_people_f per,
         apps.per_all_assignments_f pas 
      WHERE
         per.person_id = pas.person_id 
         AND pas.primary_flag = 'Y' 
         AND pas.assignment_status_type_id ( + ) = 1 
         AND sysdate BETWEEN nvl(per.effective_start_date, sysdate) AND nvl(per.effective_end_date, sysdate) 
         AND sysdate BETWEEN nvl(pas.effective_start_date, sysdate) AND nvl(pas.effective_end_date, sysdate) 
   )
   pas1 
WHERE
   wppl.plan_prop_pos_org = hou.organization_id 
   AND wppl.biennium = '2022-23' 
   AND wppl.position_plan_line_id = xtam.position_plan_line_id ( + ) 
   AND xtam.latest_version_flag = 'Y' 
   AND xtam.delete_flag = 'N' 
   AND wppl.current_position_id = pas1.position_id ( + ) 
   AND wppl.plan_pos_planning_status IN 
   (
      'N',
      'C'
   )
--   AND ROWNUM <= 1 --TBD