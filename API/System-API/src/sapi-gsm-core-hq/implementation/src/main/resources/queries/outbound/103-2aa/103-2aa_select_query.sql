with
 parm as (
                select
                /* Start Timestamp */
                 to_date(:lastRunDate,'YYYY-MM-DD') as lastRunDate
                 ,null as awardNumber
                from dual
				 )
,hzp as (
select distinct a.cust_account_id
from apps.HZ_PARTIES               p
  join apps.HZ_CUST_ACCOUNTS a on a.PARTY_ID = P.PARTY_ID
  left join apps.HZ_CUST_ACCT_RELATE_ALL r ON ( r.RELATED_CUST_ACCOUNT_ID = a.CUST_ACCOUNT_ID ) AND ( r.status = 'A' )
  left join apps.hz_cust_accounts a1 ON ( a1.cust_account_id = r.CUST_ACCOUNT_ID )
  left join apps.hz_parties p1 ON ( p1.party_id = a1.party_id )
  left join apps.HZ_CUST_ACCT_RELATE_ALL r2 ON ( r2.related_cust_account_id = a1.cust_account_id ) AND ( r2.status = 'A' )
  left join apps.hz_cust_accounts a2 ON ( a2.cust_account_id = r2.cust_account_id )
  left join apps.hz_parties p2 ON ( p2.party_id = a2.party_id )
where 1=1
and 11429 in (p.party_id, p1.party_id, p2.party_id) -- 11429 = USA
)
, x as (
select
        aa.attribute9 as UGG
    from apps.gms_awards_all aa
    inner join apps.hz_cust_accounts hzc on hzc.cust_account_id = aa.funding_source_id
    inner join apps.hz_parties hzp on hzp.party_id = hzc.party_id
    where 1=1
    group by aa.attribute9
    having 1=0
    or min(aa.attribute3) <> max(aa.attribute3)
    or min(hzp.party_name) <> max(hzp.party_name)
)
, aa as (
select
        case
            when aa.attribute9 in (select award_number from apps.gms_awards_all) then
                aa.award_number
            when aa.attribute9 in (select UGG from x) then
                aa.award_number
            when hzp.cust_account_id is not null then
                decode(nvl(nullif(nullif(aa.attribute9,'-'),'.'),''), '', aa.award_number, regexp_replace(nullif(nullif(trim(aa.funding_source_award_number),'-'),'.'), '[^a-zA-Z -9 ]', ''))
            else
                decode(nvl(nullif(nullif(trim(aa.attribute9),'-'),'.'),''), '', aa.award_number, regexp_replace(nullif(nullif(trim(aa.attribute9),'-'),'.'), '[^a-zA-Z -9 ]', ''))
        end as Award_Reference_ID
    ,   case
            when hzp.cust_account_id is not null then
                regexp_replace(trim(aa.attribute9), '[^a-zA-Z -9 ]', '')
            else
                regexp_replace(nullif(nullif(trim(aa.funding_source_award_number),'-'),'.'), '[^a-zA-Z -9 ]', '')
        end as Sponsor_Award_Reference_Number
    ,   aa.*
    from apps.gms_awards_all aa
    cross apply parm
    left join hzp on hzp.cust_account_id = aa.funding_source_id
    where 1=1
    and (
                           (aa.creation_date >= parm.lastRunDate and aa.creation_date < SYSDATE)
                        or (aa.last_update_date >= parm.lastRunDate and aa.last_update_date < SYSDATE)
        )
    and aa.funding_source_id is not null
--    and (aa.attribute9 is not null or aa.attribute4 = aa.attribute13) -- report as one award line if no UGG and agreement LC = award LC
    and aa.type not in ('1GFAC','1GFSTB','2FIHMN','2FISCN','2FIHWA','2FISTP','2FIGDF','2FIWSS','2FIRBM','7NWTGF') -- these Funds are to be closed (added 1GFAC, e-mail from Gomathi on 22-Aug-2023)
    and not (aa.status = 'CLOSED' and regexp_replace(aa.attribute4, '[^ -9]', '') = '0') -- rh 2023-12-14
    and (parm.awardNumber is null or aa.award_number = parm.awardNumber)
)
, g as (
select
 aa.Award_Reference_ID
,aa.award_number as Grant_ID
,aa.start_date_active as Award_Line_Start_Date
,aa.end_date_active as Award_Line_End_Date
,regexp_replace(trim(aa.award_short_name), '[^a-zA-Z -9 ]', '') || ' (' || to_char(aa.start_date_active, 'DD/MM/YYYY') || '-' || to_char(aa.end_date_active, 'DD/MM/YYYY') || ')' as Award_Line_Description
--,aa.type as Fund
,'Contributor_' || s.account_number as Contributor_ID
,hzp.party_name as Contributor_Name
,s.account_number as Contributor_Code
,s.creation_date as Contributor_Availability_Date
--,'RO_' || ou.organization_id as Responsible_Organization_ID
--,substr(ou.attribute4,1,2) as Region
,aa.status as Award_Status
from aa
inner join apps.hz_cust_accounts s
	 on s.cust_account_id = aa.funding_source_id
--inner join apps.hr_all_organization_units ou
--	 on ou.organization_id = replace(replace(replace(replace(aa.Attribute8, chr(10), ''),chr(13), '' ),chr(9),'') ,chr(26),'')
inner join apps.hz_parties hzp
	 on hzp.party_id = s.party_id
--	and substr(hzp.party_name,1,6) <> 'PUB - '
--	and upper(hzp.party_name) not like '%DO NOT USE%'
where 1=1
--  and aa.status <> 'CLOSED'
)
select
 g.Grant_ID as AWARD_ID
--,decode (g.Award_Status, 'ON HOLD', 'DNU ', '') || g.Grant_ID || ' - ' || g.Award_Line_Description as AWARD_NAME (rh 2026-02-11)
,decode (g.Award_Status, 'ON_HOLD', 'DNU ', 'CLOSED', 'DNU ', '') || g.Grant_ID || ' - ' || g.Award_Line_Description as AWARD_NAME
--,g.Grant_ID || ' - ' || g.Award_Line_Description as AWARD_NAME (rh 2025-11-21)
,g.Grant_ID as AWARD_CODE
--,'N' as AWARD_INCLUDE_AWARD_ID_IN_NAME
,'0' as AWARD_INCLUDE_AWARD_CODE_IN_NAME
,g.Award_Line_Start_Date as AWARD_AVAILABILITY_DATE
,'Award Number' as AWARD_ORGANIZATION_TYPE
,'Award Number' as AWARD_ORGANIZATION_SUBTYPE
,'Everyone' as AWARD_VISIBILITY
--,decode(g.Award_Status, 'CLOSED', 'Y', 'N') as Award_Inactive
--,fps.segment_value || '_' || g.Fund as Fund
--,g.Organization_ID as Responsible_Organization_ID
,g.Contributor_ID as CONTRIBUTOR_ID
,g.Contributor_Name
,g.Contributor_Code
--,'0' as INCLUDE_CONTRIBUTOR_ID_IN_NAME
,'0' as INCLUDE_CONTRIBUTOR_CODE_IN_NAME
,g.Contributor_Availability_Date
,'Contributor' as CONTRIBUTOR_ORGANIZATION_TYPE
,'Contributor' as CONTRIBUTOR_ORGANIZATION_SUBTYPE
,'Everyone' as CONTRIBUTOR_VISIBILITY
,'CUSTOM_ORGANIZATION_06' as CONTRIBUTOR_WORKTAG_TYPE
,'Organization_Reference_ID' as CONTRIBUTOR_ID_TYPE
--,g.Fund as Fund_ID
--,g.Grant_Hierarchy
from g
order by 1
