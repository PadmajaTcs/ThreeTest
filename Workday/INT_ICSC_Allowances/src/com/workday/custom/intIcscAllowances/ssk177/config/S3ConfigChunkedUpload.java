package com.workday.custom.intIcscAllowances.ssk177.config;

import java.util.Map;

public class S3ConfigChunkedUpload extends S3ConfigBase {

	@Override
	protected void addAmazonHeaders(Map<String, String> headers) throws Exception {
		super.addAmazonHeaders(headers);
		
        headers.put("x-amz-storage-class", "REDUCED_REDUNDANCY");
        headers.put("content-encoding", "" + "aws-chunked");
        headers.put("x-amz-decoded-content-length", String.valueOf(contentLength));
   	}
}
