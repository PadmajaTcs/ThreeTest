package com.workday.custom.intIcscAllowances.ssk181;

import java.io.BufferedWriter;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.KeyStore;
import java.security.KeyStore.PrivateKeyEntry;
import java.security.PrivateKey;
import java.security.Signature;
import java.security.spec.PKCS8EncodedKeySpec;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.Base64;
import java.util.Base64.Encoder;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.apache.commons.lang3.StringUtils;

import com.capeclear.capeconnect.attachments.io.FileBackedManagedData;
import com.capeclear.mediation.MediationContext;
import com.workday.custom.intIcscAllowances.SSKUtils;

public class TokenGenerator {
	private static final String JWT_HEADER = "{\"alg\":\"RS256\",\"typ\":\"JWT\"}";
	private static final char DOUBLE_QUOTE = '"';
	
	public static String getJsonWebToken(MediationContext mc) throws Throwable {
		@SuppressWarnings("unchecked")
		Map<String, Object> claims = (Map<String, Object>)(mc.getProperty("inClaimsMap"));
		
		String tzName = String.valueOf(mc.getProperty("inTimezone"));
		Integer expirySeconds = Integer.valueOf((int)mc.getProperty("inExpires"));		
		
		Boolean isIAT = Boolean.valueOf(String.valueOf(mc.getProperty("inIncludeIssuedAtTimeClaim")));
		Boolean isEXP = Boolean.valueOf(String.valueOf(mc.getProperty("inIncludeExpiresAtTimeClaim")));
		
		String claimPayload = composeClaimsPayload(claims, isIAT.booleanValue(), isEXP.booleanValue(), ZoneId.of(tzName), expirySeconds.intValue());
		
		PrivateKey privateKey = getPrivateKey(mc);
		if (privateKey == null) {
			throw new RuntimeException("A Private Key could not be extracted from the provided configuration.");
		}
		
		String token = composeToken(mc, JWT_HEADER, claimPayload, privateKey);
		return token;
	}
	
	private static String composeClaimsPayload(Map<String, Object> claims, boolean isIAT, boolean isEXP, ZoneId tz, int expiry) throws Throwable {
		StringBuilder sb = new StringBuilder("{");
		// Sort the claims so as to ensure reproducibility for testing and troubleshooting
		List<String> claimKeys = claims.keySet().stream().sorted(String::compareToIgnoreCase).collect(Collectors.toList());
				
		boolean isAppendSeparator = false;
		for (String key : claimKeys) {
			if (isAppendSeparator) {
				sb.append(",");
			}
			sb.append(DOUBLE_QUOTE).append(key).append(DOUBLE_QUOTE).append(":");

			Object value = claims.get(key);
			if (!(value instanceof String)) {
				sb.append(String.valueOf(value));
			} else {
				sb.append(DOUBLE_QUOTE).append(String.valueOf(value)).append(DOUBLE_QUOTE);
			}
			isAppendSeparator = true;
		}
		
		ZonedDateTime createdMoment = ZonedDateTime.now(tz);
		long created = createdMoment.toInstant().getEpochSecond();
		long expires = createdMoment.plusSeconds(expiry).toInstant().getEpochSecond();

		if (isIAT && !claims.containsKey("iat")) {
			sb.append(",").append(DOUBLE_QUOTE).append("iat").append(DOUBLE_QUOTE).append(":").append(String.valueOf(created));
		}
		if (isEXP && !claims.containsKey("exp")) {
			sb.append(",").append(DOUBLE_QUOTE).append("exp").append(DOUBLE_QUOTE).append(":").append(String.valueOf(expires));
		}
		
		sb.append("}");
		return sb.toString();
	}
	
	private static URL getFileURL(MediationContext mc) throws Throwable {
		String relativeFilename = String.valueOf(mc.getProperty("localKeyAliasValue181"));
//		return new URL(mc.getBaseURL(), relativeFilename);
		IFileResourceLocator locator = (IFileResourceLocator)mc.getProperty("localFileResourceLocator181");
		return new URL(locator.getContextualURL(mc, relativeFilename));
	}
	
	private static PrivateKey getPrivateKey(MediationContext mc) throws Throwable {
		if (Boolean.valueOf(String.valueOf(mc.getProperty("localIsKeystore181")))) {
			return getPrivateKeyFromKeystore(mc);
		} else {
			return getPrivateKeyFromFile(mc);
		}
	}
	
	private static PrivateKey getPrivateKeyFromKeystore(MediationContext mc) throws Throwable {
		String jksFormat = String.valueOf(mc.getProperty("inKeystoreFormat"));
		String jksPassword = String.valueOf(mc.getProperty("inKeystorePassword"));
		String jksAlias = String.valueOf(mc.getProperty("inKeystoreAlias"));
		
		Object aliasPassword = mc.getProperty("inKeystoreAliasPassword");
		String jksAliasPassword = null;
		boolean isUseAliasPassword = false;

		if (aliasPassword != null) {
			jksAliasPassword = String.valueOf(aliasPassword);
			isUseAliasPassword = StringUtils.isNotBlank(jksAliasPassword);
		}
		KeyStore keystore = KeyStore.getInstance(jksFormat);
		keystore.load(getFileURL(mc).openStream(), jksPassword.toCharArray());

		PrivateKey returnValue = null;
		if (isUseAliasPassword) {
			KeyStore.PasswordProtection protectionParam = new KeyStore.PasswordProtection(jksAliasPassword.toCharArray());
			PrivateKeyEntry pke = (PrivateKeyEntry)keystore.getEntry(jksAlias, protectionParam);
 			returnValue = pke.getPrivateKey();
		} else {
			returnValue = (PrivateKey)keystore.getKey(jksAlias, jksPassword.toCharArray());
		}
		
		return returnValue;
	}
	
	private static PrivateKey getPrivateKeyFromFile(MediationContext mc) throws Throwable {
		byte[] privateKey = SSKUtils.readInputStreamToByteArray(getFileURL(mc).openStream());

		String pkcs8PrivateKey = new String(privateKey, StandardCharsets.US_ASCII);
		pkcs8PrivateKey = pkcs8PrivateKey.replace("-----BEGIN PRIVATE KEY-----", "").replace("-----END PRIVATE KEY-----", "").replace("\r", "").replace("\n", "");
		privateKey = Base64.getDecoder().decode(pkcs8PrivateKey);
		
		KeyFactory keyFactory = KeyFactory.getInstance("RSA");
		PKCS8EncodedKeySpec privSpec = new PKCS8EncodedKeySpec(privateKey);
        PrivateKey rsaKey = (PrivateKey) keyFactory.generatePrivate(privSpec);
        
		return rsaKey;
	}

	private static String composeToken(MediationContext mc, String headerObject, String claimPayloadObject, PrivateKey privateKey) throws Throwable {
		Boolean isDebugMode = Boolean.valueOf(String.valueOf(mc.getProperty("inDebugMode")));
		
		// Per rfc7515, section 2: base64 URL encoding omits padding  
		Encoder urlEncoder = Base64.getUrlEncoder().withoutPadding();

		String urlEncodedHeader = urlEncoder.encodeToString(headerObject.getBytes(StandardCharsets.US_ASCII));
		String urlEncodedClaims = urlEncoder.encodeToString(claimPayloadObject.getBytes(StandardCharsets.US_ASCII));
		
		String headerAndClaims = urlEncodedHeader + "." + urlEncodedClaims;
		
		Signature privateSignature = Signature.getInstance("SHA256withRSA");
		privateSignature.initSign(privateKey);
		privateSignature.update(headerAndClaims.getBytes("UTF-8"));
		String urlEncodedSignature = urlEncoder.encodeToString(privateSignature.sign());
		
		String returnValue = headerAndClaims + "." + urlEncodedSignature;
		
		if (isDebugMode) {
			FileBackedManagedData fbmd = SSKUtils.createUnreferencedTypedData(mc, "text/plain");
			BufferedWriter writer = SSKUtils.getUTF8BufferedStreamWriter(fbmd);
			
			writer.write("JWT Debug Support File");
			writer.newLine();
			writer.newLine();
			writer.write("Raw Header:");
			writer.newLine();
			writer.write(headerObject);
			writer.newLine();
			writer.newLine();
			writer.newLine();
			writer.write("Raw Payload/Claims:");
			writer.newLine();
			writer.write(claimPayloadObject);
			writer.newLine();
			writer.newLine();
			writer.newLine();
			writer.write("Base64-Encoded Header and Payload:");
			writer.newLine();
			writer.write(headerAndClaims);
			writer.newLine();
			writer.newLine();
			writer.newLine();
			writer.write("JSON Web Token with Signature:");
			writer.newLine();
			writer.write(returnValue);
			writer.newLine();
			
			writer.flush();
			writer.close();
			
			SSKUtils.storeUnreferencedTypedDataToVariable(mc, fbmd, "debug181", "text/plain");
		}
		
		return returnValue;
	}
}
