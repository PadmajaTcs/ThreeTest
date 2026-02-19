const { HttpRequestConfigAnalyzer } = require('./httpRequestConfigAnalyzer');
const { BaseProcessor } = require('../baseProcessor');
const { HTTP_REQUEST_CONFIG_CSV_FILE_PATH, HTTP_REQUEST_CONFIG_XLSX_FILE_PATH } = require('../config');

const csvHeaders = [
  { id: 'file', title: 'file' },
  { id: 'scenario', title: 'scenario' },
  { id: 'name', title: 'name' },
  { id: 'docName', title: 'doc:name' },
  { id: 'docId', title: 'doc:id' },
  { id: 'basePath', title: 'basePath' },
  { id: 'responseTimeout', title: 'responseTimeout' },
  { id: 'host', title: 'host' },
  { id: 'protocol', title: 'protocol' },
  { id: 'port', title: 'port' },
  { id: 'tlsContext', title: '<tls:context> exist' },
  { id: 'hardcodedAttributes', title: 'Hardcoded Attributes { basePath, responseTimeout, host, port}' },
  { id: 'extraProperties', title: 'Extra Properties' },
  { id: 'streaming', title: 'Streaming Attributes' },
  { id: 'passFail', title: 'Pass/Fail' },
];

class HttpRequestConfigProcessor extends BaseProcessor {
  constructor() {
    super(
      HttpRequestConfigAnalyzer.analyzeHttpRequestConfigAttributes,
      HTTP_REQUEST_CONFIG_CSV_FILE_PATH,
      HTTP_REQUEST_CONFIG_XLSX_FILE_PATH,
      csvHeaders
    );
  }
}

module.exports = { HttpRequestConfigProcessor };