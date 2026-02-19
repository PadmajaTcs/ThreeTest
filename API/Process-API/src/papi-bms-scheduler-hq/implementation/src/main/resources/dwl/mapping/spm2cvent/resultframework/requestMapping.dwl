%dw 2.0
output application/json
---
{
  "id": vars.ids.output2,
  "category": p("cvent.resultframework.category"),
  "name": p("cvent.resultframework.name2"),
  "code": p("cvent.resultframework.code2"),
  "required": false,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": vars.objectiveData map
      {
        "text": $.SPM_ResultCode__c ++ " " ++ $.SPM_ResultStatement__c
      }
    
  }
}