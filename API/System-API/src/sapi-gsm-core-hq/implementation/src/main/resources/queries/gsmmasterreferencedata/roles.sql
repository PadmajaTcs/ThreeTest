SELECT
   :xCorrelationId as X_CORRELATION_ID,
   ffv.flex_value position_title,
   ffv.flex_value_id,
   ffv.enabled_flag IS_ACTIVE 
FROM
   apps.fnd_flex_values ffv,
   apps.fnd_flex_value_sets ffvs 
WHERE
   ffvs.flex_value_set_name = 'XXWHO_HRM_POSITION_TITLE' 
   AND ffv.flex_value_set_id = ffvs.flex_value_set_id 
   AND ffv.enabled_flag = 'Y'