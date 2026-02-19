package com.workday.custom.aunit.intIcscAllowances.utilities;

@SuppressWarnings("unused")
public class AunitConfigException extends Exception {

	private static final long serialVersionUID = 5361779369004035631L;

	public AunitConfigException(String message) {
		super(message);
	}

	private AunitConfigException() {
		super();
	}

	private AunitConfigException(String message, Throwable cause, boolean enableSuppression, boolean writableStackTrace) {
		super(message, cause, enableSuppression, writableStackTrace);
	}

	private AunitConfigException(String message, Throwable cause) {
		super(message, cause);
	}

	private AunitConfigException(Throwable cause) {
		super(cause);
	}
}
