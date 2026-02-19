package com.workday.custom.intIcscAllowances.ssk177.utils;

public class HttpResponse {
	private String message = null;
	private int code = -1;
	
    public HttpResponse() {
		super();
	}

    public HttpResponse(String message, int code) {
		super();
		this.message = message;
		this.code = code;
	}

	public boolean isSuccess() {
    	return code < 400;
    }

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public int getCode() {
		return code;
	}

	public void setCode(int code) {
		this.code = code;
	}
	
	public String getCodeAsString() {
		return String.valueOf(code);
	}

}
