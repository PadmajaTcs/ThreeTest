package com.workday.custom.intIcscAllowances.ssk149.model;

public class ReferenceID {
	private String id;
	private String type;
	private String parentId;
	private String parentType;
	
	@Override
	public int hashCode() {
		final int prime = 31;
		int result = 1;
		result = prime * result
				+ ((type == null) ? 0 : type.hashCode())
				+ ((parentId == null) ? 0 : parentId.hashCode())
				+ ((parentType == null) ? 0 : parentType.hashCode());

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
		
		if (!(obj instanceof ReferenceID)) {
			return false;
		}

		ReferenceID other = (ReferenceID)obj;
		
		if (type == null) {
			if (other.type != null) {
				return false;
			}
		} else if (!type.equals(other.type)) {
			return false;
		}
		
		if (parentId == null) {
			if (other.parentId != null) {
				return false;
			}
		} else if (!parentId.equals(other.parentId)) {
			return false;
		}
		
		if (parentType == null) {
			if (other.parentType != null) {
				return false;
			}
		} else if (!type.equals(other.parentType)) {
			return false;
		}		
		
		return true;
	}

	public ReferenceID(String id, String type) {
		super();
		this.id = id;
		this.type = type;
	}

	public ReferenceID(String id, String type, String parentId, String parentType) {
		super();
		this.id = id;
		this.type = type;
		this.parentId = parentId;
		this.parentType = parentType;
	}

	public String getId() {
		return id;
	}

	public String getType() {
		return type;
	}

	public String getParentId() {
		return parentId;
	}

	public String getParentType() {
		return parentType;
	}
	
	public boolean hasParentId() {
		return parentId != null;
	}
	
	public boolean hasParentType() {
		return parentType != null;
	}
}
