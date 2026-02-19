const { SftpConfigAnalyzer } = require('./sftpConfigAnalyzer');
const { BaseProcessor } = require('../baseProcessor');
const { SFTP_CONFIG_CSV_FILE_PATH, SFTP_CONFIG_XLSX_FILE_PATH } = require('../config');

const csvHeaders = [
  { id: 'file', title: 'file' },
  { id: 'name', title: 'name' },
  { id: 'docName', title: 'doc:name' },
  { id: 'docId', title: 'doc:id' },
  { id: 'docDescription', title: 'doc:description' },
  { id: 'host', title: 'host' },
  { id: 'port', title: 'port' },
  { id: 'username', title: 'username' },
  { id: 'password', title: 'password' },
  { id: 'identityFile', title: 'identityFile' },
  { id: 'passphrase', title: 'passphrase' },
  { id: 'connectionTimeout', title: 'connectionTimeout' },
  { id: 'preferredAuthMethods', title: 'preferredAuthenticationMethods' },
  { id: 'preferredAuthMethodsValidation', title: 'preferredAuthMethodsValidation' },
  { id: 'workingDir', title: 'workingDir' },
  { id: 'knownHostsFile', title: 'knownHostsFile' },
  { id: 'hasReconnectForever', title: '<reconnect-forever> exist' },
  { id: 'poolingProfileValidation', title: 'Pooling Profile Validation' },
  { id: 'reconnectionValidation', title: 'Reconnection Validation' },
  { id: 'sapConcurAuthValidation', title: 'SapConcur Auth Validation' },
  { id: 'hardcodedAttributes', title: 'Hardcoded Attributes { host, port, username, password, identityFile, passphrase }' },
  { id: 'extraAttributes', title: 'Extra Attributes' },
  { id: 'extraElements', title: 'Extra Elements' },
  { id: 'passFail', title: 'Pass/Fail' },
];

class SftpConfigProcessor extends BaseProcessor {
  constructor() {
    super(
      SftpConfigAnalyzer.analyzeSftpConfigAttributes,
      SFTP_CONFIG_CSV_FILE_PATH,
      SFTP_CONFIG_XLSX_FILE_PATH,
      csvHeaders
    );
  }
}

module.exports = { SftpConfigProcessor };