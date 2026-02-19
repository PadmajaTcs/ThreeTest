%dw 2.0
/*
* 20250724 - sai vanukuru - initial draft 
* 20250828 - sai vanukuru - parameterized property values
* 20260115 - Aurelia Cadar - Changed to map based on id
*/
output application/json
---
vars.responseData map ({
    meetingId: $.id,
    project1: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project1')))..value)) reduce $,
    project1_cost: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project1Amount')))..value)) reduce $,
    project2: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project2')))..value)) reduce $,
    project2_cost: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project2Amount')))..value)) reduce $,
    project3: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project3')))..value)) reduce $,
    project3_cost: (flatten(($.questions filter((i,in)-> i.id == p('cvent.properties.1055.filterValues.project3Amount')))..value)) reduce $
})