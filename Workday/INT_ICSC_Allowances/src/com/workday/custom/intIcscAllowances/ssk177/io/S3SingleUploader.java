package com.workday.custom.intIcscAllowances.ssk177.io;

import java.io.OutputStream;
import java.net.URL;
import java.util.Map;

import com.workday.custom.intIcscAllowances.ssk177.config.AWS4SignerForAuthorizationHeader;
import com.workday.custom.intIcscAllowances.ssk177.config.S3ConfigSingleUpload;
import com.workday.custom.intIcscAllowances.ssk177.utils.HttpResponse;
import com.workday.custom.intIcscAllowances.ssk177.utils.HttpUtils;

public class S3SingleUploader implements IS3Uploader {

	private S3ConfigSingleUpload config;
	
	public S3SingleUploader(S3ConfigSingleUpload config) {
		super();
		this.config = config;
	}

	@Override
	public HttpResponse upload(OutputStream responseStream) throws Exception {
        HttpResponse response = null;

        URL endpointURL = config.getEndpointURL();
		AWS4SignerForAuthorizationHeader signer = new AWS4SignerForAuthorizationHeader(endpointURL, config.getMethod(), "s3", config.getRegion());
		
		Map<String, String> headers = config.getHeaders();
        headers.put("x-amz-content-sha256", signer.getHash(config));
        headers.put("Authorization", signer.computeSignature(config, headers, null));
        
        response = HttpUtils.invokeHttpRequest(endpointURL, config.getMethod(), headers, config.getContentBytes(), responseStream);
        return response;
	}

}
