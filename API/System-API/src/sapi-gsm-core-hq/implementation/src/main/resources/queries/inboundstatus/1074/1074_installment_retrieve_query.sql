select * from apps.XXWHO_CEM_ERROR where
object_type= 'XXWHO_CEM_AWDINS_CREATION_STG'
and error_code= 'CEM14'
and cem_interface_id = :batchId