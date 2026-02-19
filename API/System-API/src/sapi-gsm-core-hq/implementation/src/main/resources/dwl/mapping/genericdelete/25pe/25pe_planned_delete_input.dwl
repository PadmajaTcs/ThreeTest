/*
* 20250728 - Marius Paraschiv + Mapping the parameter value
*/
{
	SPM_PROJ_INTERFACE_ID: vars.batchId
} pluck ((value, key, index) -> (key): value)