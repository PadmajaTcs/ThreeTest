package com.workday.custom.intIcscAllowances.ssk177.mediations;

import static com.capeclear.assembly.annotation.Component.Type.outtransport;

import java.io.InputStream;
import java.io.OutputStream;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.assembly.annotation.Property;
import com.capeclear.assembly.annotation.Property.Edit;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationException;
import com.capeclear.mediation.impl.cc.MediationTube;
import com.workday.custom.intIcscAllowances.SSKUtils;
import com.workday.custom.intIcscAllowances.ssk177.config.S3ConfigBase;
import com.workday.custom.intIcscAllowances.ssk177.config.S3ConfigChunkedUpload;
import com.workday.custom.intIcscAllowances.ssk177.config.S3ConfigSingleUpload;
import com.workday.custom.intIcscAllowances.ssk177.io.IS3Uploader;
import com.workday.custom.intIcscAllowances.ssk177.io.S3ChunkedUploader;
import com.workday.custom.intIcscAllowances.ssk177.io.S3SingleUploader;
import com.workday.custom.intIcscAllowances.ssk177.utils.HttpResponse;


/**
 * Custom outtransport
 *
 * TODO Modify the Component annotation. Also add Property annotations to any
 * bean pattern methods you add and want to appear in the Assembly Editor.
 */
@Component(
        name = "S3UploadBean",
        type = outtransport,
        toolTip = "",
        scope = "prototype",
        smallIconPath = "icons/S3UploadBean_16.png",
        largeIconPath = "icons/S3UploadBean_24.png"
        )
public class S3UploadBean {

	public static Map<String, String> getMapForHeaders() {
		return new HashMap<String, String>();
	}
	
	private String method;
	private String useStreamingPropertyName;
	private String headersPropertyName;
	
	private String dataLocationPropertyName;
	private String resultsLocationPropertyName;
	
	private String regionPropertyName;
	private String bucketPropertyName;
	private String filenamePropertyName;
	private String accessKeyPropertyName;
	private String secretKeyPropertyName;

	public String getMethod() {
		return method;
	}

	public String isUseStreamingPropertyName() {
		return useStreamingPropertyName;
	}

	public String getHeadersPropertyName() {
		return headersPropertyName;
	}

	public String getDataLocationPropertyName() {
		return dataLocationPropertyName;
	}

	public String getResultsLocationPropertyName() {
		return resultsLocationPropertyName;
	}

	public String getRegionPropertyName() {
		return regionPropertyName;
	}

	public String getBucketPropertyName() {
		return bucketPropertyName;
	}

	public String getFilenamePropertyName() {
		return filenamePropertyName;
	}

	public String getAccessKeyPropertyName() {
		return accessKeyPropertyName;
	}

	public String getSecretKeyPropertyName() {
		return secretKeyPropertyName;
	}

	@Property(name = "HTTP Method", edit = Edit.DEFAULT)
	public void setMethod(String method) {
		this.method = method;
	}

	@Property(name = "Use Streaming Delivery Property Name", edit = Edit.DEFAULT)
	public void setUseStreamingPropertyName(String useStreaming) {
		this.useStreamingPropertyName = useStreaming;
	}

	@Property(name = "Optional HTTP Headers Property Name", edit = Edit.DEFAULT)
	public void setHeadersPropertyName(String headers) {
		this.headersPropertyName = headers;
	}

	@Property(name = "Data Location Property Name", edit = Edit.DEFAULT)
	public void setDataLocationPropertyName(String dataLocation) {
		this.dataLocationPropertyName = dataLocation;
	}

	@Property(name = "Results Location Property Name", edit = Edit.DEFAULT)
	public void setResultsLocationPropertyName(String resultsLocation) {
		this.resultsLocationPropertyName = resultsLocation;
	}

	@Property(name = "AWS Region Property Name", edit = Edit.DEFAULT)
	public void setRegionPropertyName(String region) {
		this.regionPropertyName = region;
	}

	@Property(name = "S3 Bucket Property Name", edit = Edit.DEFAULT)
	public void setBucketPropertyName(String bucket) {
		this.bucketPropertyName = bucket;
	}

	@Property(name = "S3 Filename Property Name", edit = Edit.DEFAULT)
	public void setFilenamePropertyName(String filename) {
		this.filenamePropertyName = filename;
	}

	@Property(name = "AWS Access Key Property Name", edit = Edit.DEFAULT)
	public void setAccessKeyPropertyName(String accessKey) {
		this.accessKeyPropertyName = accessKey;
	}

	@Property(name = "AWS Secret Key Property Name", edit = Edit.DEFAULT)
	public void setSecretKeyPropertyName(String secretKey) {
		this.secretKeyPropertyName = secretKey;
	}

	private boolean isUseStreaming(MediationContext context) {
		Object v = context.getProperty(useStreamingPropertyName);
		return (v == null) ? true : Boolean.parseBoolean(String.valueOf(v));
	}

	@SuppressWarnings("unchecked")
	private Map<String, String> getCustomHeaders(MediationContext context) {
		Object v = context.getProperty(headersPropertyName);
		return (v == null) ? null : (Map<String, String>)v;
	}

	private String getDataLocation(MediationContext context) {
		return context.getProperty(dataLocationPropertyName).toString();
	}

	private String getResultsLocation(MediationContext context) {
		return context.getProperty(resultsLocationPropertyName).toString();
	}

	private String getRegion(MediationContext context) {
		return context.getProperty(regionPropertyName).toString();
	}

	private String getBucket(MediationContext context) {
		return context.getProperty(bucketPropertyName).toString();
	}

	private String getFilename(MediationContext context) {
		return context.getProperty(filenamePropertyName).toString();
	}

	private String getAccessKey(MediationContext context) {
		return context.getProperty(accessKeyPropertyName).toString();
	}

	private String getSecretKey(MediationContext context) {
		return context.getProperty(secretKeyPropertyName).toString();
	}

	private Map<String, String> getContextHeaders(MediationContext context) {
		Map<String, String> returnValue = new HashMap<String, String>();
		
		for (@SuppressWarnings("unchecked")
		Iterator<String> i = context.getMessage().getHeaderNameIterator(); i.hasNext();) {
			String name = i.next();
			returnValue.put(name, context.getMessage().getHeader(name));
		}
		
		return returnValue;
	}

	private InputStream getRequestBodyContents(MediationContext context, String dataLocation) throws Exception {
		if ("message".equalsIgnoreCase(dataLocation)) {
			return SSKUtils.getMessageInputStream(context);
		} else {
			return SSKUtils.getVariableInputStream(context, dataLocation);
		}
	}
	
	private long getRequestBodyLength(MediationContext context, String dataLocation) throws Exception {
		if ("message".equalsIgnoreCase(dataLocation)) {
			return context.getMessage().getLength(0);
		} else {
			return context.getVariables().get(dataLocation).getLength();
		}
	}
	
	private String getRequestBodyContentType(MediationContext context, String dataLocation) throws Exception {
		if ("message".equalsIgnoreCase(dataLocation)) {
			return context.getMessage().getMimeType(0);
		} else {
			return context.getVariables().get(dataLocation).getMimeType();
		}
	}

	/**
	 * This method is called by the Assembly framework.
	 *
	 * Use the <code>MediationContext</code> to access objects in the context, such
	 * as the message, properties and variables e.g.
	 * <ul>
	 * <li><code>MediationMessage msg = arg0.getMessage();</code></li>
	 * <li><code>String myPropValue = (String)arg0.getProperty("myprop");</code></li>
	 * <li><code>Source myVar = arg0.getVariables().getVariable("myvar");</code></li>
	 * </ul>
	 */
	@ComponentMethod
	public void process(InputStream in, OutputStream out) throws MediationException {
		MediationContext context = MediationTube.getCurrentMediationContext();

		try {
			if (method == null || method.isEmpty()) {
				throw new MediationException("S3UploadBean HTTP Method is not set");
			} else if (!"PUT".equalsIgnoreCase(method)) {
				throw new MediationException("Unsupported HTTP Method (" + method + ") for AWS S3 Delivery");
			}
			
			boolean isUseStreaming = isUseStreaming(context);

			IS3Uploader uploader = null;
			
			if (isUseStreaming) {
				S3ConfigChunkedUpload config = configureChunkedDelivery(context);
				uploader = new S3ChunkedUploader(config);
			} else {
				S3ConfigSingleUpload config = configureUploadDelivery(context);
				uploader = new S3SingleUploader(config);
			}

			HttpResponse response = uploader.upload(out);
			context.setProperty("localHttpCode177", response.getCodeAsString());
			context.setProperty("localHttpMessage177", response.getMessage());

			if (!response.isSuccess()) {
				throw new RuntimeException(response.getCodeAsString() + " " + response.getMessage());
			}
		} catch (Exception e) {
			throw new MediationException("S3UploadBean Exception", e);
		}
	}
	
	private S3ConfigChunkedUpload configureChunkedDelivery(MediationContext context) throws Exception {
		S3ConfigChunkedUpload config = new S3ConfigChunkedUpload();
		configureDelivery(context, config);
		return config;
	}
	
	private S3ConfigSingleUpload configureUploadDelivery(MediationContext context) throws Exception {
		S3ConfigSingleUpload config = new S3ConfigSingleUpload();
		configureDelivery(context, config);
		return config;
	}
	
	private void configureDelivery(MediationContext context, S3ConfigBase config) throws Exception {
		config.setEndpointURL(context.getDynamicEndpoint());
		config.setMethod(this.method);

		config.setContextHeaders(getContextHeaders(context));
		config.setCustomHeaders(getCustomHeaders(context));
		
		String dataLocation = getDataLocation(context);
		config.setDataLocation(dataLocation);
		config.setContentLength(getRequestBodyLength(context, dataLocation));
		config.setContents(getRequestBodyContents(context, dataLocation));
		config.setContentType(getRequestBodyContentType(context, dataLocation));
		config.setResultsLocation(getResultsLocation(context));

		config.setRegion(getRegion(context));
		config.setBucket(getBucket(context));
		config.setFilename(getFilename(context));
		config.setAccessKey(getAccessKey(context));
		config.setSecretKey(getSecretKey(context));
	}
}
