%dw 2.0
output application/json
/*
 * 20230512 - Blagojche Rajchinoski
 * 20241013 - jerome carton : use global variable for result
 * 20260108 - Aurelia Cadar - Update field names
 * 20260114 - Aurelia Cadar - Revert to PascalCase
 */
---
{
	result : Mule::p("backgroundcheckIds.UnderReview"),
	vrId : flatten(vars.submitccresponse map $.VerificationRequest.Id),
	source : vars.submitccresponse map (payload01,indexOfPayload01) -> 
		     {
				(payload01.VerificationRequest.Id) :
 				 payload01.VerificationRequest.Subjects map 
 				  if ($.UNSanctionSubject == true) 
 				  	  ("UN Sanction List") ++ ":" ++ $.SubjectId 
 				  else 
 				      ("ClearCheck database") ++ ":" ++ $.SubjectId

			 }
}