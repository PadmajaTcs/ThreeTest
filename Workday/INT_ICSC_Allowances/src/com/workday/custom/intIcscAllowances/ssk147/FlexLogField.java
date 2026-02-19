package com.workday.custom.intIcscAllowances.ssk147;

public class FlexLogField implements Cloneable {
	private String parameter;
	private String header;
	private String cloudLogAlias;
	private String etvXttAlias;
	
	public FlexLogField() {
		super();
	}

	public FlexLogField(String parameter, String header) {
		super();
		this.parameter = parameter;
		this.header = header;
		this.cloudLogAlias = null;
		this.etvXttAlias = null;
	}

	public String getParameter() {
		return parameter;
	}

	public void setParameter(String parameter) {
		this.parameter = parameter;
	}

	public String getHeader() {
		return header;
	}

	public void setHeader(String header) {
		this.header = header;
	}

	public String getCloudLogAlias() {
		return cloudLogAlias;
	}

	public void setCloudLogAlias(String cloudLogAlias) {
		this.cloudLogAlias = cloudLogAlias;
	}

	public boolean isSetCloudLogAlias() {
		return cloudLogAlias != null && cloudLogAlias.trim() != "";
	}

	public String getEtvXttAlias() {
		return etvXttAlias == null ? "" : etvXttAlias;
	}

	public void setEtvXttAlias(String etvXttAlias) {
		this.etvXttAlias = etvXttAlias;
	}

	@Override
	protected Object clone() throws CloneNotSupportedException {
		Object theClone = super.clone();
		
		FlexLogField f = (FlexLogField)theClone;
		f.header = new String(this.header);
		f.parameter = new String(this.parameter);
		f.cloudLogAlias = new String(this.cloudLogAlias);
		f.etvXttAlias = new String(this.etvXttAlias);
		
		return theClone;
	}
	
	public FlexLogField replicate() throws Throwable {
		return (FlexLogField)this.clone();
	}

	@Override
	public int hashCode() {
		final int prime = 31;
		int result = super.hashCode();
		
		result = prime * result + ((parameter == null) ? 0 : parameter.hashCode());
		result = prime * result + ((header == null) ? 0 : header.hashCode());
		result = prime * result + ((cloudLogAlias == null) ? 0 : cloudLogAlias.hashCode());
		result = prime * result + ((etvXttAlias == null) ? 0 : etvXttAlias.hashCode());

		return result;
	}

	@Override
	public boolean equals(Object obj) {
		if (this == obj) {
			return true;
		}
		
		if (obj == null) {
			return false;
		}
		
		if (!(obj instanceof FlexLogField)) {
			return false;
		}

		FlexLogField other = (FlexLogField)obj;
		
		if (parameter == null) {
			if (other.parameter != null) {
				return false;
			}
		} else if (!parameter.equals(other.parameter)) {
			return false;
		}
		
		if (header == null) {
			if (other.header != null) {
				return false;
			}
		} else if (!header.equals(other.header)) {
			return false;
		}
		
		if (cloudLogAlias == null) {
			if (other.cloudLogAlias != null) {
				return false;
			}
		} else if (!cloudLogAlias.equals(other.cloudLogAlias)) {
			return false;
		}
		
		if (etvXttAlias == null) {
			if (other.etvXttAlias != null) {
				return false;
			}
		} else if (!etvXttAlias.equals(other.etvXttAlias)) {
			return false;
		}
		
		return true;
	}

	@Override
	public String toString() {
		return header;
	}
}
