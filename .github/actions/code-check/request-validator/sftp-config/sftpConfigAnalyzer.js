const { AnalyzerUtils } = require('../analyzerUtils');

const STATUS = {
  VALID: 'valid',
  INVALID: 'invalid',
};

const CONSTANTS = {
  POOLING_EXPECTED: {
    maxIdle: '1',
    minEvictionMillis: '60000',
    evictionCheckIntervalMillis: '30000',
  },
  RECONNECT_EXPECTED: {
    frequency: '10000',
    count: '10',
    blocking: 'false',
  },
  ALLOWED_AUTH_METHODS: ['PUBLIC_KEY', 'PASSWORD', 'GSSAPI_WITH_MIC'],
  UNDEFINED: 'undefined',
  YES: 'yes',
};

function validatePoolingProfile(poolingProfile) {
  if (!poolingProfile) {
    return { status: STATUS.INVALID, message: 'pooling-profile is mandatory' };
  }

  const attributes = poolingProfile._attributes || {};
  for (const [key, expectedValue] of Object.entries(CONSTANTS.POOLING_EXPECTED)) {
    if (attributes[key] !== expectedValue) {
      return {
        status: STATUS.INVALID,
        message: `pooling-profile ${key} must be "${expectedValue}"`,
      };
    }
  }
  return { status: STATUS.VALID };
}

function validateReconnection(reconnectionElement) {
  if (!reconnectionElement) {
    return {
      status: STATUS.INVALID,
      message: '<reconnection> element is mandatory',
    };
  }

  const reconnectElement =
    reconnectionElement['reconnect'] ||
    (Array.isArray(reconnectionElement) &&
      reconnectionElement.find(element => element['reconnect']));

  const reconnectAttributes =
    reconnectElement && reconnectElement._attributes
      ? reconnectElement._attributes
      : reconnectElement?.['reconnect']?._attributes;

  if (!reconnectAttributes) {
    return {
      status: STATUS.INVALID,
      message: '<reconnect> element or its attributes are missing',
    };
  }

  const expectedFrequency = CONSTANTS.RECONNECT_EXPECTED.frequency;
  const expectedCount = CONSTANTS.RECONNECT_EXPECTED.count;
  const expectedBlocking = CONSTANTS.RECONNECT_EXPECTED.blocking;

  const actualFrequency = reconnectAttributes.frequency;
  const actualCount = reconnectAttributes.count;
  const actualBlocking = reconnectAttributes.blocking;

  if (
    actualFrequency !== expectedFrequency ||
    actualCount !== expectedCount ||
    actualBlocking !== expectedBlocking
  ) {
    return {
      status: STATUS.INVALID,
      message: `<reconnect> must have frequency="${expectedFrequency}", count="${expectedCount}", blocking="${expectedBlocking}"`,
    };
  }

  return { status: STATUS.VALID };
}


function parsePreferredAuthMethods(raw) {
  if (typeof raw === 'string' && raw.startsWith('#')) {
    try {
      return JSON.parse(raw.slice(1).replace(/'/g, '"'))[0] || [];
    } catch {
      return [];
    }
  }
  return [];
}

function validateAuthMethods(methods) {
  const allValid = methods.every((m) => CONSTANTS.ALLOWED_AUTH_METHODS.includes(m));
  return {
    status: allValid ? STATUS.VALID : STATUS.INVALID,
    message: allValid ? '' : `must include only ${CONSTANTS.ALLOWED_AUTH_METHODS.join(', ')}`,
  };
}

function validateCredentials(password, identityFile, passphrase) {
  if (password === CONSTANTS.UNDEFINED) {
    if (identityFile === CONSTANTS.UNDEFINED || passphrase === CONSTANTS.UNDEFINED) {
      return {
        status: STATUS.INVALID,
        message: 'either password or (identityFile and passphrase) must be provided',
      };
    }
  }
  return { status: STATUS.VALID };
}

class SftpConfigAnalyzer {
  static analyzeSftpConfigAttributes(item, filePath) {
    const configAttributes = item._attributes || {};
    const {
      name = CONSTANTS.UNDEFINED,
      'doc:name': documentName = CONSTANTS.UNDEFINED,
      'doc:id': documentId = CONSTANTS.UNDEFINED,
      'doc:description': documentDescription = CONSTANTS.UNDEFINED,
    } = configAttributes;

    const extraConfigAttributes = AnalyzerUtils.findExtraProperties(
      Object.keys(configAttributes),
      ['name', 'doc:name', 'doc:id', 'doc:description'],
    );

    const connection = item['sftp:connection'] || {};
    const connectionAttributes = connection._attributes || {};
    const {
      host = CONSTANTS.UNDEFINED,
      port = CONSTANTS.UNDEFINED,
      username = CONSTANTS.UNDEFINED,
      password = CONSTANTS.UNDEFINED,
      identityFile = CONSTANTS.UNDEFINED,
      passphrase = CONSTANTS.UNDEFINED,
      connectionTimeout = CONSTANTS.UNDEFINED,
      preferredAuthenticationMethods: preferredAuthRaw = CONSTANTS.UNDEFINED,
      workingDir = CONSTANTS.UNDEFINED,
      knownHostsFile = '',
    } = connectionAttributes;

    const poolingProfileValidation = validatePoolingProfile(connection['pooling-profile'] || null);

    const reconnection = connection.reconnection || null;
    const reconnectionValidation = validateReconnection(reconnection);
    const hasReconnectForever =
      reconnection && reconnection['reconnect-forever'] ? CONSTANTS.YES : CONSTANTS.UNDEFINED;

    const authMethods = parsePreferredAuthMethods(preferredAuthRaw);
    const authMethodsValidation = validateAuthMethods(authMethods);

    const credentialValidation = validateCredentials(password, identityFile, passphrase);

    const expectedConnectionAttributes = [
      'host',
      'port',
      'username',
      'password',
      'identityFile',
      'passphrase',
      'connectionTimeout',
      'preferredAuthenticationMethods',
      'workingDir',
      'knownHostsFile',
    ];
    const extraConnectionAttributes = AnalyzerUtils.findExtraProperties(
      Object.keys(connectionAttributes),
      expectedConnectionAttributes,
    );

    const expectedChildren = ['reconnection', 'pooling-profile'];
    const actualChildren = Object.keys(connection).filter((k) => k !== '_attributes');
    const extraChildElements = AnalyzerUtils.findExtraProperties(actualChildren, expectedChildren);

    const extraAttributesFromChildren = [];
    extraChildElements.forEach((child) => {
      const element = connection[child];
      if (element && element._attributes) {
        extraAttributesFromChildren.push(...Object.keys(element._attributes));
      }
    });

    const extraAttributes = [
      ...extraConfigAttributes,
      ...extraConnectionAttributes,
      ...extraAttributesFromChildren,
    ];

    let validationStatus = STATUS.VALID;
    const validations = [
      poolingProfileValidation,
      reconnectionValidation,
      authMethodsValidation,
      credentialValidation,
    ];

    if (
      validations.some((v) => v.status === STATUS.INVALID && v.message !== '') ||
      extraAttributes.length > 0 ||
      extraChildElements.length > 0
    ) {
      validationStatus = STATUS.INVALID;
    }

    const hardcodedAttributes = AnalyzerUtils.checkForHardcodedValues({
      host,
      port,
      username,
      password,
      identityFile,
      passphrase,
    });

    validationStatus = AnalyzerUtils.validateRequiredProps(
      {
        name,
        'doc:name': documentName,
        'doc:id': documentId,
        'doc:description': documentDescription,
        host,
        port,
        username,
        password,
        identityFile,
        passphrase,
        connectionTimeout,
        preferredAuthRaw,
        workingDir,
        hasReconnectForever,
      },
      validationStatus,
      hardcodedAttributes,
    );

    const passFail = validationStatus === STATUS.VALID ? 'Pass' : 'Fail';
    const correlationId = `${Date.now()}-${Math.random().toString(36).slice(2, 11)}`;

    return {
      file: filePath,
      name,
      documentName,
      documentId,
      documentDescription,
      host,
      port,
      username,
      password,
      identityFile,
      passphrase,
      connectionTimeout,
      preferredAuthMethods: preferredAuthRaw,
      preferredAuthMethodsValidation: authMethodsValidation.status,
      workingDir,
      knownHostsFile,
      hasReconnectForever,
      poolingProfileValidation: poolingProfileValidation.status,
      reconnectionValidation: reconnectionValidation.status,
      authValidation: credentialValidation.status,
      hardcodedAttributes: hardcodedAttributes.join(', '),
      extraAttributes: extraAttributes.join(', '),
      extraElements: extraChildElements.join(', '),
      validationStatus,
      passFail,
      correlationId,
    };
  }
}

module.exports = { SftpConfigAnalyzer };
