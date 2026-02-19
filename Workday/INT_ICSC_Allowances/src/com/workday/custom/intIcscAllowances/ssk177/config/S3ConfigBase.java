package com.workday.custom.intIcscAllowances.ssk177.config;

import java.io.InputStream;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.SimpleTimeZone;

public abstract class S3ConfigBase {

	protected URL endpointURL;
	protected String method;
	
	protected boolean isUseStreaming;
	protected String dataLocation;
	protected InputStream contents;
	protected long contentLength;
	protected String contentType;
	protected String resultsLocation;

	protected Map<String, String> contextHeaders;
	protected Map<String, String> customHeaders;
	
	protected String region;
	protected String bucket;
	protected String filename;
	protected String accessKey;
	protected String secretKey;

    protected final SimpleDateFormat dateTimeFormat;
    protected final SimpleDateFormat dateStampFormat;
    private Date now;
    
    protected String dateTimeStamp;
    protected String dateStamp;

    /** format strings for the date/time and date stamps required during signing **/
    public static final String ISO8601BasicFormat = "yyyyMMdd'T'HHmmss'Z'";
    public static final String DateStringFormat = "yyyyMMdd";

    public S3ConfigBase() {
		super();

        dateTimeFormat = new SimpleDateFormat(ISO8601BasicFormat);
        dateTimeFormat.setTimeZone(new SimpleTimeZone(0, "UTC"));
        dateStampFormat = new SimpleDateFormat(DateStringFormat);
        dateStampFormat.setTimeZone(new SimpleTimeZone(0, "UTC"));
        
        now = new Date();

        dateTimeStamp = dateTimeFormat.format(now);
        dateStamp = dateStampFormat.format(now);
	}

	public URL getEndpointURL() throws Exception {
		return endpointURL;
	}

	public void setEndpointURL(String url) throws Exception {
		endpointURL = new URL(url);
	}

	public String getMethod() {
		return method;
	}

	public void setMethod(String method) {
		this.method = method;
	}

	public boolean isUseStreaming() {
		return isUseStreaming;
	}

	public void setUseStreaming(boolean isUseStreaming) {
		this.isUseStreaming = isUseStreaming;
	}

	public String getDataLocation() {
		return dataLocation;
	}

	public void setDataLocation(String dataLocation) {
		this.dataLocation = dataLocation;
	}

	public InputStream getContents() {
		return contents;
	}

	public void setContents(InputStream contents) throws Exception {
		this.contents = contents;
	}

	public long getContentLength() {
		return contentLength;
	}

	public void setContentLength(long contentLength) {
		this.contentLength = contentLength;
	}

	public String getContentType() {
		return contentType;
	}

	public void setContentType(String contentType) {
		this.contentType = contentType;
	}

	public String getResultsLocation() {
		return resultsLocation;
	}

	public void setResultsLocation(String resultsLocation) {
		this.resultsLocation = resultsLocation;
	}

	public Map<String, String> getContextHeaders() {
		return contextHeaders;
	}

	public void setContextHeaders(Map<String, String> contextHeaders) {
		this.contextHeaders = contextHeaders;
	}

	public Map<String, String> getCustomHeaders() {
		return customHeaders;
	}

	public void setCustomHeaders(Map<String, String> customHeaders) {
		this.customHeaders = customHeaders;
	}

	public String getRegion() {
		return region;
	}

	public void setRegion(String region) {
		this.region = region;
	}

	public String getBucket() {
		return bucket;
	}

	public void setBucket(String bucket) {
		this.bucket = bucket;
	}

	public String getFilename() {
		return filename;
	}

	public void setFilename(String filename) {
		this.filename = filename;
	}

	public String getAccessKey() {
		return accessKey;
	}

	public void setAccessKey(String accessKey) {
		this.accessKey = accessKey;
	}

	public String getSecretKey() {
		return secretKey;
	}

	public void setSecretKey(String secretKey) {
		this.secretKey = secretKey;
	}

	public String getDateTimeStamp() {
		return dateTimeStamp;
	}

	public void setDateTimeStamp(String dateTimeStamp) {
		this.dateTimeStamp = dateTimeStamp;
	}

	public String getDateStamp() {
		return dateStamp;
	}

	public void setDateStamp(String dateStamp) {
		this.dateStamp = dateStamp;
	}
	
	protected int getContentLengthAsInt() {
		return Long.valueOf(contentLength).intValue();
	}

	public Map<String, String> getHeaders() throws Exception {
		Map<String, String> returnValue = new HashMap<String, String>();
		contextHeaders.putAll(returnValue);
		if (customHeaders != null) {
			customHeaders.putAll(returnValue);
		}
		addAmazonHeaders(returnValue);
		return returnValue;
	}
	
	protected void addAmazonHeaders(Map<String, String> headers) throws Exception {
		headers.put("x-amz-server-side-encryption", "AES256");
		headers.put("Host", calculateHostHeader());
        headers.put("x-amz-date", dateTimeStamp);
	}

	protected String calculateHostHeader() throws Exception {
		URL url = getEndpointURL();
        String hostHeader = url.getHost();
        int port = url.getPort();
        if ( port > -1 ) {
            hostHeader.concat(":" + Integer.toString(port));
        }
        return hostHeader;
	}
}
