package com.workday.custom.intIcscAllowances.ssk118;

public class DynamicXsltConfiguration {

	private String pattern;
	private String nameOfService;
	private String nameOfParent;
	private String nameOfDescendent;
	private String nameOfGrandDescendent;
	private String nameOfGreatGrandDescendent;
	private String[] summaryElementNames;
	
	public DynamicXsltConfiguration(String pattern, String nameOfService, String nameOfParent, String nameOfDescendent, String[] summaryElementNames) {
		super();
		
		this.pattern = pattern;
		this.nameOfService = nameOfService;
		this.nameOfParent = nameOfParent;
		this.nameOfDescendent = nameOfDescendent;
		this.nameOfGrandDescendent = null;
		this.nameOfGreatGrandDescendent = null;
		
		if (summaryElementNames == null) {
			this.summaryElementNames = new String[0];
		} else {
			this.summaryElementNames = summaryElementNames;
		}
	}

	public DynamicXsltConfiguration(String pattern, String nameOfService, String nameOfParent, String nameOfDescendent, String nameOfGrandDescendent, String nameOfGreatGrandDescendent, String[] summaryElementNames) {
		super();
		
		this.pattern = pattern;
		this.nameOfService = nameOfService;
		this.nameOfParent = nameOfParent;
		this.nameOfDescendent = nameOfDescendent;
		this.nameOfGrandDescendent = nameOfGrandDescendent;
		this.nameOfGreatGrandDescendent = nameOfGreatGrandDescendent;
		
		if (summaryElementNames == null) {
			this.summaryElementNames = new String[0];
		} else {
			this.summaryElementNames = summaryElementNames;
		}
	}

	public String getPattern() {
		return pattern;
	}

	public String getNameOfService() {
		return nameOfService;
	}
	
	public String getNameOfParent() {
		return nameOfParent;
	}

	public String getNameOfDescendent() {
		return nameOfDescendent;
	}

	public String getNameOfGrandDescendent() {
		return nameOfGrandDescendent;
	}

	public String getNameOfGreatGrandDescendent() {
		return nameOfGreatGrandDescendent;
	}
	
	public String getSummaryElementsAsXsltSequence() {
		StringBuilder sb = new StringBuilder().append("(");
		for (int x = 0; x < summaryElementNames.length; x++) {
			if (x > 0) {
				sb.append(",");
			}
			sb.append("'").append(summaryElementNames[x]).append("'");
		}
		sb.append(")");
		return sb.toString();
	}

	@Override
	public String toString() {
		return new StringBuilder()
				.append(super.toString())
				.append(" pattern=[")
				.append(pattern)
				.append("] path=[")
				.append(nameOfParent)
				.append("/")
				.append(nameOfDescendent)
				.append("/")
				.append(nameOfGrandDescendent)
				.append("/")
				.append(nameOfGreatGrandDescendent)
				.append("]")
				.toString();
	}
}
