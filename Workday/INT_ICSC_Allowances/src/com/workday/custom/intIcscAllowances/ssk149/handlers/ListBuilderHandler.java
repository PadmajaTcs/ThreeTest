package com.workday.custom.intIcscAllowances.ssk149.handlers;

import java.util.Set;

public class ListBuilderHandler {

	private Set<String> theList;
	
	public ListBuilderHandler(Set<String> theList) {
		super();
		this.theList = theList;
	}

	public void processId(String value) throws Exception {
		theList.add(value);
	}
}
