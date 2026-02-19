package com.workday.custom.intIcscAllowances.ssk161;

import org.apache.http.client.methods.HttpPost;

/**
 * HTTP Client Method for sending a DELETE with a body.
 * org.apache.http.client.methods.HttpDelete does not support sending a body.
 *
 */
class DeleteWithBody extends HttpPost {
	public DeleteWithBody(String url) {
		super(url);
	}

	@Override
	public String getMethod() {
		return "DELETE";
	}

}
