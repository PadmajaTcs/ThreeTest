%dw 2.0
output application/json
/* 
* 20250725 Sunip Bhattacharya Added dataweave for finding files
*/
var fileNamesOne = payload.attributes.fileName
var fileNamesExpected = p('genericOneOutbound.expectedFiles') splitBy ","
---
((((fileNamesOne map ((item, index) ->
	{
	    "filename" : item,
	    "processing" : fileNamesExpected map ((item1, index1) -> item contains item1)
	}
	)) map ((item2, index) ->
	{
    "filename" : item2.filename,
    "toProcess" : item2.processing contains  true 
	}
)) filter ($.toProcess == true)).filename) default []