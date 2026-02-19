package com.workday.custom.intIcscAllowances.ssk161;

import static com.capeclear.assembly.annotation.Component.Type.outtransport;

import java.io.InputStream;
import java.util.Iterator;

import org.apache.commons.codec.binary.Base64;
import org.apache.http.HttpResponse;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPatch;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.client.methods.HttpPut;
import org.apache.http.client.methods.HttpRequestBase;
import org.apache.http.entity.ContentType;
import org.apache.http.entity.InputStreamEntity;
import org.apache.http.impl.client.DefaultHttpClient;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.assembly.annotation.Property;
import com.capeclear.assembly.annotation.Property.Edit;
import com.capeclear.mediation.MediationContext;
import com.capeclear.mediation.MediationException;
import com.workday.custom.intIcscAllowances.SSKUtils;

/**
 * Custom HTTP out transport to send a DELETE with a body. 4/7/2021: This is a
 * workaround for the current inability of the http-out assembly component to
 * make a DELETE call with a body.
 */
@Component(name = "CallBulkDelete_161", type = outtransport, toolTip = "", scope = "prototype")
public class DeleteHttpsOut {

	private String method;
	private Boolean useBasicAuth;
	private String usernamePropertyName;
	private String passwordPropertyName;

	public String getMethod() {
		return method;
	}

	public Boolean getUseBasicAuth() {
		return useBasicAuth;
	}

	public String getUsernamePropertyName() {
		return usernamePropertyName;
	}

	public String getPasswordPropertyName() {
		return passwordPropertyName;
	}

	@Property(name = "method", edit = Edit.DEFAULT)
	public void setMethod(String method) {
		this.method = method;
	}

	@Property(name = "useBasicAuth", edit = Edit.DEFAULT)
	public void setUseBasicAuth(Boolean useBasicAuth) {
		this.useBasicAuth = useBasicAuth;
	}

	@Property(name = "usernamePropertyName", edit = Edit.DEFAULT)
	public void setUsernamePropertyName(String usernamePropertyName) {
		this.usernamePropertyName = usernamePropertyName;
	}

	@Property(name = "passwordPropertyName", edit = Edit.DEFAULT)
	public void setPasswordPropertyName(String passwordPropertyName) {
		this.passwordPropertyName = passwordPropertyName;
	}

	private void setHeaders(MediationContext context, HttpRequestBase request) {
		for (@SuppressWarnings("unchecked")
		Iterator<String> i = context.getMessage().getHeaderNameIterator(); i.hasNext();) {
			String name = i.next();
			request.setHeader(name, context.getMessage().getHeader(name));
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
	public void process(com.capeclear.mediation.MediationContext context) throws MediationException {
		// TODO implement

		try {
			// this.method = "PATCH";

			if (method == null || method.isEmpty()) {
				throw new MediationException("method not set");
			}

			HttpRequestBase request = null;
			InputStream contents = null;

			switch (getMethod()) {
			case "GET":
				request = new HttpGet(context.getDynamicEndpoint());
				break;
			case "POST":
				request = new HttpPost(context.getDynamicEndpoint());
				contents = SSKUtils.getMessageInputStream(context);
				
				((HttpPost) request).setEntity(new InputStreamEntity(contents, context.getMessage().getLength(0),
						ContentType.create(context.getMessage().getMimeType(0))));
				break;
			case "PUT":
				request = new HttpPut(context.getDynamicEndpoint());
				contents = SSKUtils.getMessageInputStream(context);
				
				((HttpPost) request).setEntity(new InputStreamEntity(contents, context.getMessage().getLength(0),
						ContentType.create(context.getMessage().getMimeType(0))));
				break;
			case "PATCH":
				request = new HttpPatch(context.getDynamicEndpoint());
				contents = SSKUtils.getMessageInputStream(context);
				
				((HttpPatch) request).setEntity(new InputStreamEntity(contents, context.getMessage().getLength(0),
						ContentType.create(context.getMessage().getMimeType(0))));
				break;
			case "DELETE":
				request = new DeleteWithBody(context.getDynamicEndpoint());
				contents = SSKUtils.getMessageInputStream(context);
				
				((DeleteWithBody) request).setEntity(new InputStreamEntity(contents, context.getMessage().getLength(0),
						ContentType.create(context.getMessage().getMimeType(0))));
				break;
			default:
				throw new MediationException("Unsupported method " + method);

			}

			setHeaders(context, request);

			this.useBasicAuth = false;

			if (getUseBasicAuth()) {
				String encoding = new String(
						Base64.encodeBase64((context.getProperty(getUsernamePropertyName()).toString() + ":"
								+ context.getProperty(getPasswordPropertyName()).toString()).getBytes()));
				request.setHeader("Authorization", "Basic " + encoding);
			}

			DefaultHttpClient httpClient = new DefaultHttpClient();
			HttpResponse response = httpClient.execute(request);
			context.getMessage().setMessagePart(0, response.getEntity().getContentType().getValue(),
					response.getEntity().getContent());

		} catch (Exception e) {
			throw new MediationException("DeleteHttpsOutBULK", e);
		}
	}
}
