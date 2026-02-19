package com.workday.custom.intIcscAllowances.ssk177.io;

import java.io.DataOutputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Map;

import com.workday.custom.intIcscAllowances.ssk177.config.AWS4SignerForChunkedUpload;
import com.workday.custom.intIcscAllowances.ssk177.config.S3ConfigChunkedUpload;
import com.workday.custom.intIcscAllowances.ssk177.utils.HttpResponse;
import com.workday.custom.intIcscAllowances.ssk177.utils.HttpUtils;

public class S3ChunkedUploader implements IS3Uploader {

	private S3ConfigChunkedUpload config;
	
	public S3ChunkedUploader(S3ConfigChunkedUpload config) {
		super();
		this.config = config;
	}

	@Override
	public HttpResponse upload(OutputStream responseStream) throws Exception {
        HttpResponse response = null;

        int bufferSize = 64 * 1024;
        byte[] buffer = new byte[bufferSize];
        int bytesRead = 0;
        
        URL endpointURL = config.getEndpointURL();
        AWS4SignerForChunkedUpload signer = new AWS4SignerForChunkedUpload(endpointURL, config.getMethod(), "s3", config.getRegion());

        HttpURLConnection connection = null;
        DataOutputStream outputStream = null;

		Map<String, String> headers = config.getHeaders();
        headers.put("x-amz-content-sha256", AWS4SignerForChunkedUpload.STREAMING_BODY_SHA256);
        headers.put("content-length", String.valueOf(signer.calculateChunkedContentLength(config, buffer.length)));
        headers.put("Authorization", signer.computeSignature(config, headers, null));

        connection = HttpUtils.createHttpConnection(endpointURL, config.getMethod(), headers);
        outputStream = new DataOutputStream(connection.getOutputStream());
        
        while ((bytesRead = config.getContents().read(buffer, 0, buffer.length)) != -1) {
        	byte[] chunk = signer.constructSignedChunk(bytesRead, buffer, config);
        	outputStream.write(chunk);
        	outputStream.flush();
        }
    	
		//final chunk
		byte[] finalChunk = signer.constructSignedChunk(0, buffer, config);
		outputStream.write(finalChunk);
		outputStream.flush();
		outputStream.close();
		
		response = HttpUtils.executeHttpRequest(connection, responseStream);
		return response;
	}

}
