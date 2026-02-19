%dw 2.0
output application/json
---
{
  "id": vars.ids.output1,
  "category": p("cvent.resultframework.category"),
  "name": p("cvent.resultframework.name1"),
  "code": p("cvent.resultframework.code1"),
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