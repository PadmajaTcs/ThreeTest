package com.workday.custom.intIcscAllowances.ssk177.config;

import java.io.InputStream;
import java.util.Map;

public class S3ConfigSingleUpload extends S3ConfigBase {

	private byte[] contentBytes;
	
	//always set the contentLength first
	@Override
	public void setContents(InputStream contents) throws Exception {
		super.setContents(contents);
		contentBytes = new byte[getContentLengthAsInt()];
		contents.read(contentBytes);
	}

	public byte[] getContentBytes() {
		return contentBytes;
	}

	@Override
	protected void addAmazonHeaders(Map<String, String> headers) throws Exception {
		super.addAmazonHeaders(headers);
		
        headers.put("x-amz-storage-class", "REDUCED_REDUNDANCY");
        headers.put("content-length", String.valueOf(contentLength));
	}
}
