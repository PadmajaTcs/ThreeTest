%dw 2.0
output application/json
/*
 * 20250724- thanees ahmed - inital draft for request payload to cvent
 */
---
[{
    id: payload.opMeetingRequestId,
    status: if (payload.status == "E") "API Project Approver Failure" else "Ready for Budget Approval",
    questions:[({
        "id": p('cvent.properties.projectApprovers2CVENT.project1ApproverEmail'),
                "value": [
                    (payload.opProject1Approver)
                ]
    })  if(payload.opProject1Approver != null),
    ({
        "id": p('cvent.properties.projectApprovers2CVENT.project2ApproverEmail'),
                "value": [
                    (payload.opProject2Approver)
                ]
    })  if(payload.opProject2Approver != null),
    ({
        "id": p('cvent.properties.projectApprovers2CVENT.project3ApproverEmail'),
                "value": [
                    (payload.opProject3Approver)
                ]
    })  if(payload.opProject3Approver != null)],
	(statusNote : (([payload.opPa1ErrorMesg , payload.opPa2ErrorMesg , payload.opPa3ErrorMesg]) filter (item) -> item != null) joinBy " | ") if(payload.status == "E")
}]