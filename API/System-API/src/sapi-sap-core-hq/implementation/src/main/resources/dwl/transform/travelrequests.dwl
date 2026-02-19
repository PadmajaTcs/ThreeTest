%dw 2.0
/*
* INT 350 - Mapping file Requests Travel
*/
output application/json skipNullOn= "everywhere"

fun getRequestsTravel(requestTravelRef) = (
    do {
        var travel = requestTravelRef.data
        var operation = requestTravelRef.operations
    ---
    if (requestTravelRef != null)
    {
        data: travel map (entity, indexOf) -> {
            href: entity.href,
            id: entity.id,
            approvalStatus: entity.approvalStatus.name,
            approvalStatusId: entity.approvalStatusId,
            approved: entity.approved,
            approverFirstName: entity.approver.firstName,
            approverLastName: entity.approver.lastName,
            businessPurpose: entity.businessPurpose,
            canceledPostApproval: entity.canceledPostApproval,
            closed: entity.closed,
            creationDate: entity.creationDate,
            endDate: entity.endDate,
            everSentBack: entity.everSentBack,
            hasAgencyProposals: entity.hasAgencyProposals,
            hasLineItemsConfigured: entity.hasLineItemsConfigured,
            highestExceptionLevel: entity.highestExceptionLevel,
            isAttachmentAvailable: entity.isAttachmentAvailable,
            name: entity.name,
            ownerFirstName: entity.owner.firstName,
            ownerLastName: entity.owner.lastName,
            pendingApproval: entity.pendingApproval,
            requestId: entity.requestId,
            startDate: entity.startDate,
            submitDate: entity.submitDate,
            totalApprovedAmountValue: entity.totalApprovedAmount.value,
            totalApprovedAmountCurrency: entity.totalApprovedAmount.currency,
            totalPostedAmountValue: entity.totalPostedAmount.value,
            totalPostedAmountCurrency: entity.totalPostedAmount.currency,
            totalRemainingAmountValue: entity.totalRemainingAmount.value,
            totalRemainingAmountCurrency: entity.totalRemainingAmount.currency,
            'type': entity.'type'.label,
            comment: entity.comment,
            startTime: entity.startTime
        },
        operations: operation map (item, indexOp) -> {
            rel: item.rel,
            href: item.href
        } 
    }
    else
        null
})
---
getRequestsTravel(payload)

