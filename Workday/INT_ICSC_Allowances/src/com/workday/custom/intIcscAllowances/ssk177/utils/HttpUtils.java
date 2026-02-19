package com.workday.custom.intIcscAllowances.ssk177.utils;

import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Map;

/**
 * Handles all request and response interactions over an HTTP connection - wrapper for the REST API
 * 
 * Original/inspiration code provided by Amazon in samples for AWS Signature Version 4 calculations.
 * See <a>https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-examples-using-sdks.html</a>
 * 
 * Code updated and modified for Workday Studio and Studio StarterKit by Workday Professional Services.
 * @author john.smail
 */
public class HttpUtils {

    public static HttpResponse invokeHttpRequest(URL endpointUrl, String httpMethod, Map<String, String> headers, byte[] requestBody, OutputStream responseStream) throws Exception {
        HttpURLConnection connection = createHttpConnection(endpointUrl, httpMethod, headers);
        try {
            if (requestBody != null) {
                DataOutputStream wr = new DataOutputStream(connection.getOutputStream());
                wr.write(requestBody);
                wr.flush();
                wr.close();
            }
        } catch (Exception e) {
            throw new RuntimeException("AWS Request Failed. " + e.getMessage(), e);
        }
        return executeHttpRequest(connection, responseStream);
    }
    
    public static HttpResponse executeHttpRequest(HttpURLConnection connection, OutputStream responseStream) throws Exception {
    	HttpResponse httpResponse = new HttpResponse();
    	
        try {
            // Get Response
            InputStream is;
            try {
                is = connection.getInputStream();
            } catch (IOException e) {
                is = connection.getErrorStream();
            }
            httpResponse.setMessage(connection.getResponseMessage());
            httpResponse.setCode(connection.getResponseCode());
            
            BinaryUtils.copyStream(is, responseStream);
            return httpResponse;
        } catch (Exception e) {
            throw new RuntimeException("AWS Request Failed. " + e.getMessage(), e);
        } finally {
            if (connection != null) {
                connection.disconnect();
            }
            if (responseStream != null) {
    			responseStream.flush();
    			responseStream.close();
            }
        }
    }
    
    public static HttpURLConnection createHttpConnection(URL endpointUrl, String httpMethod, Map<String, String> headers) {
        try {
            HttpURLConnection connection = (HttpURLConnection) endpointUrl.openConnection();
            connection.setRequestMethod(httpMethod);
            
            if (headers != null) {
                for ( String headerKey : headers.keySet() ) {
                    connection.setRequestProperty(headerKey, headers.get(headerKey));
                }
            }

            connection.setUseCaches(false);
            connection.setDoInput(true);
            connection.setDoOutput(true);
            return connection;
        } catch (Exception e) {
            throw new RuntimeException("Cannot Create AWS Connection. " + e.getMessage(), e);
        }
    }
    
    public static String urlEncode(String url, boolean keepPathSlash) {
        String encoded;
        try {
            encoded = URLEncoder.encode(url, "UTF-8");
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("UTF-8 encoding is not supported.", e);
        }
        if ( keepPathSlash ) {
            encoded = encoded.replace("%2F", "/");
        }
        return encoded;
    }
    
}
