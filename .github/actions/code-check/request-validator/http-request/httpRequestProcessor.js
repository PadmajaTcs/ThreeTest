const { HttpRequestAnalyzer } = require('./httpRequestAnalyzer');
const { BaseProcessor } = require('../baseProcessor');
const { HTTP_REQUEST_CSV_FILE_PATH, HTTP_REQUEST_XLSX_FILE_PATH } = require('../config');

const csvHeaders = [
  { id: 'file', title: 'file' },
  { id: 'scenario', title: 'scenario' },
  { id: 'method', title: 'method' },
  { id: 'docName', title: 'doc:name' },
  { id: 'docId', title: 'doc:id' },
  { id: 'pathAttr', title: 'path' },
  { id: 'pathValidation', title: 'Path Validation' },
  { id: 'responseTimeout', title: 'responseTimeout' },
  { id: 'configRef', title: 'config-ref' },
  { id: 'sendCorrelationId', title: 'sendCorrelationId' },
  { id: 'correlationIdAttr', title: 'correlationId' },
  { id: 'target', title: 'target' },
  { id: 'reconnect', title: 'reconnect count' },
  { id: 'missedHeaders', title: 'Missed http:headers' },
  { id: 'extraProperties', title: 'Extra Properties' },
  { id: 'passFail', title: 'Pass/Fail' },
];

class HttpRequestProcessor extends BaseProcessor {
  constructor() {
    super(
      HttpRequestAnalyzer.analyzeHttpRequestAttributes,
      HTTP_REQUEST_CSV_FILE_PATH,
      HTTP_REQUEST_XLSX_FILE_PATH,
      csvHeaders
    );
  }
}

module.exports = { HttpRequestProcessor };