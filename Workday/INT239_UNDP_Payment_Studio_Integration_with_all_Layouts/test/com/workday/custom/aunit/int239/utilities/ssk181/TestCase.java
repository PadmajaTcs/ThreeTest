package com.workday.custom.aunit.int239.utilities.ssk181;

import java.util.HashMap;
import java.util.Map;

import com.workday.aunit.annotations.AssemblyTest;
import com.workday.aunit.annotations.AssertAfter;
import com.workday.aunit.annotations.UnitTest;
import com.workday.custom.aunit.int239.utilities.UtilitiesTestCase;

@AssemblyTest(project="INT239_UNDP_Payment_Studio_Integration_with_all_Layouts")
public class TestCase extends UtilitiesTestCase {

	public static final String PROP_PARAMETER_IN_KEYSTORE_FILE = "inKeystoreFileAlias";
	public static final String PROP_PARAMETER_IN_KEYSTORE_FORMAT = "inKeystoreFormat";
	public static final String PROP_PARAMETER_IN_KEYSTORE_PASSWORD = "inKeystorePassword";
	public static final String PROP_PARAMETER_IN_KEYSTORE_ALIAS = "inKeystoreAlias";
	public static final String PROP_PARAMETER_IN_KEYSTORE_ALIAS_PASSWORD = "inKeystoreAliasPassword";
	public static final String PROP_PARAMETER_IN_KEY_FILE = "inPkcs8KeyFile";
	public static final String PROP_PARAMETER_IN_FILE_ALIAS_MAP = "inFileAliasMap";
	public static final String PROP_PARAMETER_IN_CLAIMS_MAP = "inClaimsMap";
	public static final String PROP_PARAMETER_IN_TZ = "inTimezone";
	public static final String PROP_PARAMETER_IN_EXPIRES = "inExpires";
	public static final String PROP_PARAMETER_IN_IS_ISSUED = "inIncludeIssuedAtTimeClaim";
	public static final String PROP_PARAMETER_IN_IS_EXPIRES = "inIncludeExpiresAtTimeClaim";
	
	public static final String PROP_PARAMETER_OUT_TOKEN = "outJWT181";
	
	public static final String PROP_LOCAL_FILE_RESOURCE_LOCATOR = "localFileResourceLocator181";

	public static final String VALUE_KEYSTORE_HUBSPOT_FILE = "test/ssk/ssk181/hubspot-stage.p12";
	public static final String VALUE_KEYSTORE_HUBSPOT_PASSWORD = "Workday123!";
	public static final String VALUE_KEYSTORE_HUBSPOT_ALIAS = "hubspot-stage";
	
	public static final String VALUE_KEYSTORE_FILE_GENERATED = "test/ssk/ssk181/keystore-generated.jks";
	public static final String VALUE_KEYSTORE_FILE_GENERATED_ALIASPASS = "test/ssk/ssk181/keytool-keystore-nocerts-aliaspass.jks";
	public static final String VALUE_KEYSTORE_FILE_IMPORTED = "test/ssk/ssk181/keystore-imported.jks";
	public static final String VALUE_KEYSTORE_FILE_PKCS12 = "test/ssk/ssk181/openssl-keystore.p12";
	public static final String VALUE_KEYSTORE_FILE_PKCS12_NO_CERT = "test/ssk/ssk181/openssl-keystore-nocert.p12";
	public static final String VALUE_KEYSTORE_FILE_NO_CERT = "test/ssk/ssk181/keystore-nocert.jks";
	public static final String VALUE_KEYSTORE_PASSWORD = "Workday123!";
	public static final String VALUE_KEYSTORE_ALIAS = "Workday";
	public static final String VALUE_KEYSTORE_ALIAS_PASSWORD = "wORKDAY!321";
	
	public static final String VALUE_CTRL_FILE = "test/ssk/ssk181/control.key";
	public static final String VALUE_KEY_FILE = "test/ssk/ssk181/openssl-private-decrypted-pkcs8.key";
	
	public static final String VALUE_KEYSTORE_FILE_ALIAS = "aunit";
	
	public static final String EXPECTED_VALUE_JWT_CTRL = "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOiJQcm9mZXNzaW9uYWwgU2VydmljZXMiLCJleHAiOjE1MTYyOTkwMjIsImlhdCI6MTUxNjIzOTAyMiwiaXNzIjoiU1NLIiwic3ViIjoiR2V0SnNvbldlYlRva2VuIn0.jqW4bNoIPSGqvbfs3fpC-d3vNAnLK1xI2mFWqXm0zeNwX2YllXe9IKwqg6GzKyN0myIw5uybRl9kyIRwWMt6rXVCmeSWjyZ8RhLCpAjw0TjpNbVjdwNRKuF2UQYyoCEG0K1l6PWNaqDQUdMIdQRlI46x_gG2OZYxs8ZeFx5WBZNSIEhdKUqg2pumiuHuxsGk3oWFRp7nY8_Of8zs4JKo7KRjcxSXQRi0jDr0JjfOea_C02Z6YUjsVKjnNJXi1ftyK7qvV_U_P0PZKNQ9NvXaOZ9kJB0cqVH4tcA12dolODW58NnWg4arIjWy9ELRrIODm_m1IWV8jajfY2MeMnerYQ";
	public static final String EXPECTED_VALUE_JWT_FILE = "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOiJQcm9mZXNzaW9uYWwgU2VydmljZXMiLCJleHAiOjE1MTYyOTkwMjIsImlhdCI6MTUxNjIzOTAyMiwiaXNzIjoiU1NLIiwic3ViIjoiR2V0SnNvbldlYlRva2VuIn0.Iskf9nUVPePleZrwPlkcdvQXfZQOHcjlAvYbZ3NYzeU9v3q1jAj30SFXu5z6o5W0R5b61VgYyC_TSqKAByQg9qL0smee2cx1BPY7ZDinUhDvimVP_V2fgiFeCUZHc4mQcse0_HhEfWLiUvVkOj3PrpBMCIdD7T3kqMh1G2BS641gbypjiuddxNjlP3KKw1rbO7KzM-vUPWZBKWHbtCdZ1802E4_Ea1sSRcJl0dC5Agy3639c3CygVO5Z862IH-bT6e7cWBt8bOZDsbCsWq7wROqgqBL7dZAcWxTmsrHYfvkpfPMvTRCWCpMfm83OmPwH9g2bRTxcXYOElZCj1nddiA";
	public static final String EXPECTED_VALUE_JWT_PKCS12_NOCERT = "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOiJQcm9mZXNzaW9uYWwgU2VydmljZXMiLCJleHAiOjE1MTYyOTkwMjIsImlhdCI6MTUxNjIzOTAyMiwiaXNzIjoiU1NLIiwic3ViIjoiR2V0SnNvbldlYlRva2VuIn0.kbyUmSfYF1WG9JlW8Aj_P26o3A0-G6hvEGs0Vxyxj67wAyPq1u_8Ans09ah0sefl5jxIgdii9dUOmz_Il2BguB_-fzruBtTm-1Coi0EG_txOtRxBlE_YkHEUR_KPIbLs12b1mtbDcf23V7CuLa-0TOPN0A-d85oAP-eH52LGD7SCT3ceT63_qV9XsoAI6xf2HyEQrwtDmklrLor9aD2z6-PdRmnBa1s1IA_SD-bykKjorY1tlGBn9NqX6cieGBGZsknMHKm1EKsYGcDL3WaOZMluATJfA7nj-fH_TbxVPr5zXWxrfHoNtqLGj9Mab9vso3GVoEslS_PifYI_KRrc-g";
	public static final String EXPECTED_VALUE_JWT_HUBSPOT = "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOiJodHRwczovL3Rlc3Quc2FsZXNmb3JjZS5jb20iLCJleHAiOjE1MTYyOTkwMjIsImlzcyI6IjNNVkc5MnVfVjNVTXBWLmpYMnBRUGpLRjhfT0o4U2pCMy5BYW9sN0ZYVlNMeV9tMGZ2dDRGbFBRUW8zbEw2MndSVFZIUHFackxHaU1ZSlBjMVB3cGIiLCJzdWIiOiJodWJzcG90aW50ZWdyYXRpb25AZGVsb2l0dGUuaWUuc3RhZ2UifQ.hn4yAgS30HUo9SRTvf2pgwRzVBefKleLEYm12uLxlYKqOg8fSremDy6bBP0sfDeLYx0XXDeLD1new4wjhBikLmjSPqgxg5p1Xaz9r7mG5__yHnW1z-Q_tn93_bWuKBINTFwX4v7dsP56iCIBEAelZrBhW2cs2AXz9vEMSgHRKPkQYUksqs5D1FnULzYTWlIt4VolwVZhtaV0QjMIpavh3zXSNNglQpy-_PBZXSqXgMEXJiA9fPLSzYk_EDv82x6YJ8TOThG52NVoYdGTlDAT6uemiimP8FmGMq4rSHDl1XRygqlZjkqWH-dkJ69OgBqO-c7a17SFw_yynAPqmZ-NZQT5zygfaZzpOo3L5pYsFBMANPRMRM5-oJJH9P6Qp0tc80mdoDrfQeztRBIrcujCnc3EyxtdyIgdDeSBagZqMJ2IVpZQfTddo83QGu5h7QBRXtSKYiul7nH7m82fTkACZXXf_W_d9cF67LAZ3JImRk3L3G0UoiLaClQV-0meJZHCItkvX7HSpozG6guXYOq59EeWwNzSrbXFFZP61dVkpXMLJ3_rwOejBNpnuP8rOlS_vQj7J4iKI_jc46gnzlm-FmXiehH5K4o3Z79ceRyG5fRbUPPJSc1oatCA4r1qVjgafeC0o8sFnzXV-swMtaqjGiyNEso0DC-B5yDKwX8MbC0";

	String expectedValue = "";

	@Override
	protected void setUp() throws Exception {
		super.setUp();
			
		setupGlobalInitialization();

		ctx.setProperty(PROP_LOCAL_FILE_RESOURCE_LOCATOR, new AunitFileResourceLocator());

		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FORMAT, "JKS");
		ctx.setProperty(PROP_PARAMETER_IN_TZ, "America/New_York");
		ctx.setProperty(PROP_PARAMETER_IN_EXPIRES, Integer.valueOf(60));

		ctx.setProperty(PROP_PARAMETER_IN_IS_ISSUED, true);
		ctx.setProperty(PROP_PARAMETER_IN_IS_EXPIRES, true);
	}
	
	private Map<String, Object> getFileAliasMap(String relativeWsTestPath) {
		Map<String, Object> returnValue = new HashMap<String, Object>();
		
		returnValue.put(VALUE_KEYSTORE_FILE_ALIAS, relativeWsTestPath);
		
		return returnValue;
	}
	
	private Map<String, Object> getClaimsMap() {
		Map<String, Object> returnValue = new HashMap<String, Object>();
		
		returnValue.put("iss", "SSK");
		returnValue.put("sub", "GetJsonWebToken");
		returnValue.put("aud", "Professional Services");
		
		return returnValue;
	}
	
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Entry Points
	 * @throws Throwable 
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@UnitTest(startComponent="GetJsonWebToken")
 	public void testGetJsonWebToken_ControlKey() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEY_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_CTRL_FILE));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_CTRL;
	}
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_PrivateKey() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEY_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEY_FILE));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_FILE;
	}
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_Generated_AliasPass() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS_PASSWORD, VALUE_KEYSTORE_ALIAS_PASSWORD);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_GENERATED_ALIASPASS));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_HUBSPOT;
	}
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_Generated() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_GENERATED));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);
	}
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_JKS_Imported() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_IMPORTED));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_FILE;
	}	
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_PKCS_Imported() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FORMAT, "PKCS12");
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_PKCS12));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_FILE;
	}
		
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_PKCS_NoCert() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FORMAT, "PKCS12");
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_PKCS12_NO_CERT));

		Map<String, Object> claimsMap = getClaimsMap();
		claimsMap.put("iat", 1516239022);
		claimsMap.put("exp", 1516299022);
		
		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, claimsMap);

		expectedValue = EXPECTED_VALUE_JWT_PKCS12_NOCERT;
	}
		
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_PrivateKey_VariableTime() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEY_FILE, VALUE_KEYSTORE_FILE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEY_FILE));

		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, getClaimsMap());
	}
	
	@UnitTest(startComponent="GetJsonWebToken")
	public void testGetJsonWebToken_JavaKeystore_VariableTime() throws Throwable {
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_FILE, VALUE_KEYSTORE_FILE_ALIAS);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_PASSWORD, VALUE_KEYSTORE_PASSWORD);
		ctx.setProperty(PROP_PARAMETER_IN_KEYSTORE_ALIAS, VALUE_KEYSTORE_ALIAS);

		ctx.setProperty(PROP_PARAMETER_IN_FILE_ALIAS_MAP, getFileAliasMap(VALUE_KEYSTORE_FILE_GENERATED));

		ctx.setProperty(PROP_PARAMETER_IN_CLAIMS_MAP, getClaimsMap());
	}
	
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Test Validations
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/
	@Override
	protected void extendedExitStateVerification(Throwable t) throws Exception {

	}
	
	@AssertAfter(id = "InitializeAndFinalize_181", step = "SetValues")
	public void verifyToken() throws Exception {
		Object actual = ctx.getProperty(PROP_PARAMETER_OUT_TOKEN);
		
		assertNotNull(String.format(MESSAGE_UNEXPECTED_NULL, PROP_PARAMETER_OUT_TOKEN), actual);
		
		if (expectedValue != "") {
			assertEquals(String.format(MESSAGE_UNEXPECTED_VALUE_PROPERTY, PROP_PARAMETER_OUT_TOKEN), expectedValue, String.valueOf(actual));
		}
	}
	/**************************************************************************************************************
	 ************************************************************************************************************** 
	 * 
	 * Mocks
	 * 
	 **************************************************************************************************************
	 **************************************************************************************************************/

}
