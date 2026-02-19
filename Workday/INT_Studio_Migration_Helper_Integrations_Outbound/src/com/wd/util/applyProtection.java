package com.wd.util;

import com.capeclear.assembly.annotation.Component;
import com.capeclear.assembly.annotation.ComponentMethod;
import com.capeclear.assembly.annotation.Property;
import com.capeclear.mediation.MediationMessage;
import com.sun.xml.internal.bind.CycleRecoverable.Context;

import static com.capeclear.assembly.annotation.Component.Type.*;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.security.GeneralSecurityException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.CipherOutputStream;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SealedObject;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.PBEParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import javax.xml.transform.Source;

import org.apache.commons.codec.binary.Base64;

/**
 * Custom mediation
 * 
 */
@Component(name = "applyProtection", type = mediation, toolTip = "", scope = "prototype", smallIconPath = "icons/applyProtection_16.png", largeIconPath = "icons/applyProtection_24.png")
public class applyProtection {
	private static final String ALGO = "AES";

	/**
	 * This method is called by the Assembly framework.
	 * 
	 * Use the <code>MediationContext</code> to access objects in the context,
	 * such as the message, properties and variables e.g.
	 * <ul>
	 * <li><code>MediationMessage msg = arg0.getMessage();</code></li>
	 * <li><code>String myPropValue = (String)arg0.getProperty("myprop");</code>
	 * </li>
	 * <li><code>Source myVar = arg0.getVariables().getVariable("myvar");</code>
	 * </li>
	 * </ul>
	 * 
	 * @return
	 * @throws Exception
	 */
	@ComponentMethod
	public String process(com.capeclear.mediation.MediationContext arg0)
			throws Exception {
		String myPropValue = (String) arg0.getProperty("myprop");
		Key key = generateKey();
		Cipher c = Cipher.getInstance(ALGO);
		c.init(Cipher.ENCRYPT_MODE, key);
		byte[] encVal = c.doFinal(myPropValue.getBytes());
		byte[] encryptedValue = Base64.encodeBase64(encVal);
		System.out.println("NICK:" + encryptedValue);
		byte[] myvar = encryptedValue;
		return "nick!";
	}

	private static Key generateKey() throws Exception {
		Key key = new SecretKeySpec(keyValue, ALGO);
		return key;
	}

	private static final byte[] keyValue = new byte[] { 'T', 'h', 'e', 'B',
			'e', 's', 't', 'S', 'e', 'c', 'r', 'e', 't', 'K', 'e', 'y' };

}