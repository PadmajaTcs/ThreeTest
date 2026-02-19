        SELECT
           :xCorrelationId as X_CORRELATION_ID,
            papf.person_id,
            papf.employee_number                                                                 "Staff Number",
            papf.title,
            papf.first_name,
            papf.last_name,
            papf.middle_names,
            papf.full_name                                                                       "Full Name",
            papf.email_address,
            papf.date_of_birth,
            hl1.lookup_code                                                                      "Nationality code",
            hl1.meaning                                                                          "Nationality",
            (
                SELECT
                    phone_number
                FROM
                    apps.per_phones ph
                WHERE
                        parent_id = papf.person_id
                    AND phone_type = 'W1'
                        AND ROWNUM = 1
            )                                                                                    "PHONE NUM",
            haou.name "Org Name",
            haou.location_id Location_id,
            (select location_code from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) location_code,
            (select ADDRESS_LINE_1 from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) ADDRESS_LINE_1,
            (select ADDRESS_LINE_2 from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) ADDRESS_LINE_2,
            (select ADDRESS_LINE_3 from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) ADDRESS_LINE_3,
            (select POSTAL_CODE from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) POSTAL_CODE,
            (select TOWN_OR_CITY from apps.HR_LOCATIONS_ALL
where location_id =haou.location_id) TOWN_OR_CITY,
            (
                SELECT
                    meaning
                FROM
                    apps.hr_lookups hl6
                WHERE
                        hl6.lookup_type = 'ORG_TYPE'
                    AND hl6.lookup_code = haou.type
            )                                                                                    "Org_type",
            paaf.organization_id,
            (
                SELECT
                    level
                FROM
                    apps.hr_all_organization_units  org,
                    apps.per_org_structure_elements pose
                WHERE
                        1 = 1
                    AND org.organization_id = pose.organization_id_child
                        AND org.organization_id = paaf.organization_id
                            AND pose.org_structure_version_id = 61
                START WITH
                    pose.organization_id_parent = 101
                CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent
                           AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id
            )                                                                                    org_level,
            paaf.position_id,
            hapf.name                                                                            "Position_Name",
            (
                SELECT
                    ffv.flex_value_id
                FROM
                    apps.fnd_flex_values     ffv,
                    apps.fnd_flex_value_sets ffvs
                WHERE
                        ffvs.flex_value_set_name = 'XXWHO_HRM_POSITION_TITLE'
                    AND ffv.flex_value_set_id = ffvs.flex_value_set_id
                        AND ffv.flex_value = ppd.segment3
                            AND ffv.enabled_flag = 'Y'
            )                                                                                    "Title ID",
            ppd.segment3                                                                         "Position Title",
            ppd.segment4                                                                         "Org Unit Name",
            (
                SELECT
                    org.organization_id
                FROM
                    apps.hr_all_organization_units  org,
                    apps.per_org_structure_elements pose
                WHERE
                        1 = 1
                    AND org.organization_id = pose.organization_id_child
                        AND org.name = ppd.segment4
                            AND pose.org_structure_version_id = 61
                START WITH
                    pose.organization_id_parent = 101
                CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent
                           AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id
            )                                                                                    "Org Unit ID",
            (
                SELECT
                    level
                FROM
                    apps.hr_all_organization_units  org,
                    apps.per_org_structure_elements pose
                WHERE
                        1 = 1
                    AND org.organization_id = pose.organization_id_child
                        AND org.name = ppd.segment4
                            AND pose.org_structure_version_id = 61
                START WITH
                    pose.organization_id_parent = 101
                CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent
                           AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id
            )                                                                                    "Org Unit LEVEL",
            paaf.ass_attribute19                                                                 "Org Dept Name",
            (
                SELECT
                    org.organization_id
                FROM
                    apps.hr_all_organization_units  org,
                    apps.per_org_structure_elements pose
                WHERE
                        1 = 1
                    AND org.organization_id = pose.organization_id_child
                        AND org.name = paaf.ass_attribute19
                            AND pose.org_structure_version_id = 61
                START WITH
                    pose.organization_id_parent = 101
                CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent
                           AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id
            )                                                                                    "Org Dept ID",
            (
                SELECT
                    level
                FROM
                    apps.hr_all_organization_units  org,
                    apps.per_org_structure_elements pose
                WHERE
                        1 = 1
                    AND org.organization_id = pose.organization_id_child
                        AND org.name = paaf.ass_attribute19
                            AND pose.org_structure_version_id = 61
                START WITH
                    pose.organization_id_parent = 101
                CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent
                           AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id
            )                                                                                    "Org Dept LEVEL",
            pg.name                                                                              "Grade",
            ( trunc(paaf.effective_start_date) )                                                 effective_start_date,
            ( trunc(paaf.effective_end_date) )                                                   effective_end_date,
            paaf.assignment_id,
            ppg.segment3                                                                         "Major Office",
            (
                SELECT
                    puci.value
                FROM
                    apps.pay_user_tables_fv          put,
                    apps.pay_user_columns_fv         puc,
                    apps.pay_user_rows_f             pur,
                    apps.pay_user_column_instances_f puci
                WHERE
                        put.base_user_table_name = 'XXWHO_HRM_COUNTRY_PARAMETERS'
                    AND puc.base_user_column_name = 'ISO_COUNTRY_CODE'
                        AND put.user_table_id = puc.user_table_id
                            AND put.user_table_id = puc.user_table_id
                                AND pur.user_row_id = puci.user_row_id
                                    AND puc.user_column_id = puci.user_column_id
                                        AND sysdate BETWEEN pur.effective_start_date AND pur.effective_end_date
                                            AND sysdate BETWEEN puci.effective_start_date AND puci.effective_end_date
                                                AND pur.row_low_range_or_name = udt.value
            )                                                                                    "Country code",
            udt.value                                                                            "Country",
            (
                SELECT
                    puci.value
                FROM
                    apps.pay_user_tables_fv          put,
                    apps.pay_user_columns_fv         puc,
                    apps.pay_user_rows_f             pur,
                    apps.pay_user_column_instances_f puci
                WHERE
                        put.base_user_table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS'
                    AND puc.base_user_column_name = 'DUTY_STATION_CODE'
                        AND put.user_table_id = puc.user_table_id
                            AND put.user_table_id = puc.user_table_id
                                AND pur.user_row_id = puci.user_row_id
                                    AND puc.user_column_id = puci.user_column_id
                                        AND sysdate BETWEEN pur.effective_start_date AND pur.effective_end_date
                                            AND sysdate BETWEEN puci.effective_start_date AND puci.effective_end_date
                                                AND pur.row_low_range_or_name = udt.row_low_range_or_name
            )                                                                                    "Duty code",
            udt.row_low_range_or_name                                                            "Official Duty Station",
            to_char(trunc(to_date(papf.attribute1, 'rrrr\mm\dd hh24:mi:ss')), 'DD-MON-YYYY')     "Entry On Duty WHO",
            to_char(trunc(to_date(papf.attribute2, 'rrrr\mm\dd hh24:mi:ss')), 'DD-MON-YYYY')     "Entry On Duty UN",
            to_char(trunc(to_date(papf.attribute4, 'rrrr\mm\dd hh24:mi:ss')), 'DD-MON-YYYY')     "Retirement Date",
            paaf.ass_attribute1                                                                  "Appointment Type",
            to_char(trunc(to_date(paaf.ass_attribute2, 'rrrr\mm\dd hh24:mi:ss')), 'DD-MON-YYYY') "Contract Start Date",
            to_char(trunc(to_date(paaf.ass_attribute3, 'rrrr\mm\dd hh24:mi:ss')), 'DD-MON-YYYY') "Contract End Date",
            (
                SELECT
                    LISTAGG(ppt.user_person_type, '.') WITHIN GROUP(
                    ORDER BY
                        ppt.user_person_type DESC
                    ) "Person Type"
                FROM
                    apps.per_person_type_usages_f pptu,
                    apps.per_person_types         ppt
                WHERE
                        pptu.person_type_id = ppt.person_type_id
                    AND pptu.person_id = papf.person_id
                        AND paaf.effective_start_date BETWEEN pptu.effective_start_date AND pptu.effective_end_date
            )                                                                                    "Person Type",
            pabvf.value                                                                          "FTE",
            (
                SELECT DISTINCT
                    full_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf.supervisor_id
            )                                                                                    "Manager Full Name",
            (
                SELECT DISTINCT
                    first_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf.supervisor_id
            )                                                                                    "Manager First Name",
            (
                SELECT DISTINCT
                    last_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf.supervisor_id
            )                                                                                    "Manager Last Name",
            paaf.supervisor_id                                                                   "Manager person_id",
            (
                SELECT DISTINCT
                    email_address
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf.supervisor_id
            )                                                                                    "Manager_email_address"
           ,paaf2.supervisor_id "2nd_Level_Manager_person_id"                        
         ,(  SELECT DISTINCT
                    full_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf2.supervisor_id ) "2nd_Level_Manager_Full_Name",
             ( SELECT DISTINCT
                    first_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf2.supervisor_id  ) "2nd_Level_Manager_First_Name",
            ( SELECT DISTINCT
                    last_name
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf2.supervisor_id  ) "2nd_Level_Manager_Last_Name",
                       ( SELECT DISTINCT
                    email_address
                FROM
                    apps.per_all_people_f
                WHERE
                    trunc(sysdate) BETWEEN effective_start_date AND effective_end_date
                    AND person_id = paaf2.supervisor_id    ) "2nd_Level_Manager_email_address" 
            FROM
            apps.per_all_people_f               papf,
            apps.per_all_assignments_f          paaf,
            apps.pay_people_groups              ppg,
            apps.hr_all_organization_units      haou,
            apps.hr_all_positions_f             hapf,
            apps.per_grades                     pg,
            apps.per_grade_definitions          pgd,
            apps.per_jobs                       pj,
            apps.hr_locations_all               hal,
            apps.per_assignment_budget_values_f pabvf,
            apps.per_position_definitions       ppd,
            apps.per_all_assignments_f          paaf2,
            (
                SELECT
                    to_char(udt.user_row_id) AS user_row_id,
                    udt.value,
                    udt.row_low_range_or_name
                FROM
                    apps.xxhr_user_defined_table udt
                WHERE
                        udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS'
                    AND udt.user_column_name = 'COUNTRY'
            )                                   udt,
            (
                SELECT
                    to_char(udt2.user_row_id) AS user_row_id,
                    udt2.row_low_range_or_name
                FROM
                    apps.xxhr_user_defined_table udt2
                WHERE
                        udt2.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS'
                    AND udt2.user_column_name = 'COUNTRY'
            )                                   udt2,
            (
                SELECT
                    hl5.lookup_code,
                    hl5.meaning
                FROM
                    apps.fnd_lookup_values hl5
                WHERE
                        hl5.lookup_type = 'QUALIFYING_UNITS'
                    AND hl5.language = 'US'
            )                                   hl5,
            apps.per_periods_of_service         pps,
            (
                SELECT
                    hl1.lookup_code,
                    hl1.meaning
                FROM
                    apps.fnd_lookup_values hl1
                WHERE
                        hl1.lookup_type = 'NATIONALITY'
                    AND hl1.language = 'US'
            )                                   hl1,
            (
                SELECT
                    hl1.lookup_code,
                    hl1.meaning
                FROM
                    apps.fnd_lookup_values hl1
                WHERE
                        hl1.lookup_type = 'ORG_TYPE'
                    AND hl1.language = 'US'
            )                                   hl6,
            (
                SELECT
                    hl8.lookup_code,
                    hl8.meaning
                FROM
                    apps.fnd_lookup_values hl8
                WHERE
                        hl8.lookup_type = 'MARITAL_STATUS'
                    AND hl8.language = 'US'
                        AND hl8.start_date_active IS NOT NULL
            )                                   hl8,
            (
                SELECT
                    hl2.lookup_code,
                    hl2.meaning
                FROM
                    apps.fnd_lookup_values hl2
                WHERE
                        hl2.lookup_type = 'SEX'
                    AND hl2.description IS NULL
                        AND hl2.language = 'US'
            )                                   hl2
        WHERE
                paaf.person_id (+) = papf.person_id
            and  paaf2.person_id = paaf.supervisor_id
            AND hl1.lookup_code (+) = papf.nationality
                AND hl2.lookup_code = papf.sex
                    AND haou.organization_id (+) = paaf.organization_id
                        AND pj.job_id (+) = paaf.job_id
                            AND pps.person_id = papf.person_id
                                AND pps.person_id = paaf.person_id
                                    AND pps.period_of_service_id (+) = paaf.period_of_service_id
                                        AND hl5.lookup_code (+) = paaf.probation_unit
                                            AND hl6.lookup_code (+) = haou.type
                                                AND hl8.lookup_code = papf.marital_status
                                                    AND pg.grade_id (+) = paaf.grade_id
                                                        AND pgd.grade_definition_id (+) = pg.grade_definition_id
                                                            AND ppg.people_group_id (+) = paaf.people_group_id
                                                                AND hal.location_id (+) = paaf.location_id
                                                                    AND udt2.user_row_id (+) = ppg.segment4
                                                                        AND udt.user_row_id (+) = ppg.segment1
                                                                            AND hapf.position_id (+) = paaf.position_id
                                                                                AND ppd.position_definition_id (+) = hapf.position_definition_id
                                                                                    AND paaf.assignment_status_type_id = 1
                                                                                     AND paaf2.assignment_status_type_id = 1
                                                                                        AND paaf.assignment_id = pabvf.assignment_id
                                                                                            AND trunc(sysdate) BETWEEN papf.effective_start_date
                                                                                            AND papf.effective_end_date
                                                                                                AND trunc(sysdate) BETWEEN paaf.effective_start_date
                                                                                                AND paaf.effective_end_date
                                                                                                AND trunc(sysdate) BETWEEN paaf2.effective_start_date
                                                                                            AND paaf2.effective_end_date
                                                                                            AND trunc(sysdate) BETWEEN pabvf.
                                                                                                    effective_start_date AND pabvf.effective_end_date
                                                                                                        AND trunc(sysdate) BETWEEN hapf.
                                                                                                        effective_start_date AND hapf.
                                                                                                        effective_end_date
                                                                                                            AND sysdate BETWEEN to_date(
                                                                                                            paaf.ass_attribute2, 'rrrr\mm\dd hh24:mi:ss')
                                                                                                            AND to_date(paaf.ass_attribute3,
                                                                                                            'rrrr\mm\dd hh24:mi:ss')
                                                                                                            AND sysdate BETWEEN to_date(
                                                                                                            paaf2.ass_attribute2, 'rrrr\mm\dd hh24:mi:ss')
                                                                                                            AND to_date(paaf2.ass_attribute3,
                                                                                                            'rrrr\mm\dd hh24:mi:ss')
                                                                                                                AND papf.last_name LIKE
                                                                                                                nvl(:lastName, papf.last_name)
                                                                                                                    AND paaf.organization_id
                                                                                                                    LIKE nvl(:organizationId,
                                                                                                                    paaf.organization_id)
                                                                                                                        AND papf.email_address
                                                                                                                        LIKE nvl(:emailAddress,
                                                                                                                        papf.email_address)
        ORDER BY
            paaf.effective_start_date,
            paaf.person_id DESC