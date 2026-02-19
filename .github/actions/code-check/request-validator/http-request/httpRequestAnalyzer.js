const { ScenarioDeterminer } = require('../scenarioDeterminer');
const { AnalyzerUtils } = require('../analyzerUtils');
const { Scenario } = require('../config');

class HttpRequestAnalyzer {
  static getAllowedProps(scenario, attributes) {
    let allowedProps = ['method', 'doc:name', 'doc:id', 'config-ref', 'path', 'responseTimeout'];
    if (scenario === Scenario.Regular) {
      allowedProps.push('sendCorrelationId', 'correlationId', 'target');
    }

    if (Object.prototype.hasOwnProperty.call(attributes, 'streaming')) {
      allowedProps.push('streaming');
    }
    if (Object.prototype.hasOwnProperty.call(attributes, 'outputMimeType')) {
      allowedProps.push('outputMimeType');
    }

    return allowedProps;
  }

  static analyzeHttpRequestAttributes(item, filePath) {
    const attributes = item._attributes || {};
    const method = attributes.method || 'undefined';
    const docName = attributes['doc:name'] || 'undefined';
    const docId = attributes['doc:id'] || 'undefined';
    const pathAttr = attributes.path || 'undefined';
    const responseTimeout = attributes.responseTimeout || 'undefined';
    const configRef = attributes['config-ref'] || 'undefined';
    const sendCorrelationId = attributes.sendCorrelationId || 'undefined';
    const correlationIdAttr = attributes.correlationId || 'undefined';
    const target = attributes.target;
    const streaming = attributes.streaming || 'undefined';
    const rawOutputMimeType = attributes.outputMimeType || '';

    let scenario = ScenarioDeterminer.determineScenario(pathAttr, 'path', filePath);
    if (sendCorrelationId !== 'undefined' || correlationIdAttr !== 'undefined') {
      scenario = Scenario.Regular;
    }

    const reconnect = HttpRequestAnalyzer.determineReconnectProperty(scenario, item);
    const headersCheck = HttpRequestAnalyzer.checkHeaders(item, scenario);

    let passFail = headersCheck.passFail;

    let pathValidation = 'valid';
    if (
      pathAttr !== 'undefined' &&
      !(pathAttr.startsWith('$') || pathAttr.startsWith('{')) &&
      scenario !== Scenario.Regular
    ) {
      pathValidation = 'invalid - path should start with $ or {';
      console.log(`❌ Path validation failed in "${filePath}" → path="${pathAttr}" (${pathValidation})`);
      passFail = 'fail';
    }

    if (reconnect === 'undefined') {
      passFail = 'fail';
    }

    // Build required properties based on the scenario.
    let requiredProps = {
      method,
      'doc:name': docName,
      'doc:id': docId,
      'config-ref': configRef,
      path: pathAttr,
    };

    const allowedProps = HttpRequestAnalyzer.getAllowedProps(scenario, attributes);
    if (scenario === Scenario.Regular) {
      requiredProps = Object.assign({}, requiredProps, {
        sendCorrelationId,
        correlationId: correlationIdAttr,
      });
    }

    const extraProperties = AnalyzerUtils.findExtraProperties(Object.keys(attributes), allowedProps);
    if (extraProperties.length > 0) {
      passFail = 'fail';
      console.log(`❌ Extra properties found in "${filePath}": ${extraProperties.join(', ')}`);
    }

    passFail = AnalyzerUtils.validateRequiredProps(requiredProps, passFail);

    if (streaming === 'true') {
      if (!rawOutputMimeType || !String(rawOutputMimeType).trim()) {
        passFail = 'fail';
        console.log(`❌ streaming="true" requires outputMimeType to be set in "${filePath}"`);
      }
    } else if (streaming === 'false') {
      passFail = 'fail';
      console.log(`❌ streaming="false" is not allowed in "${filePath}"`);
    }
    return {
      file: filePath,
      scenario,
      method,
      docName,
      docId,
      pathAttr,
      responseTimeout,
      pathValidation,
      configRef,
      sendCorrelationId: scenario === Scenario.Regular ? sendCorrelationId : '',
      correlationIdAttr: scenario === Scenario.Regular ? correlationIdAttr : '',
      target: scenario === Scenario.Regular ? (target || '') : '',
      outputMimeType: streaming === 'true' ? String(rawOutputMimeType).trim() : '',
      reconnect,
      missedHeaders: headersCheck.missedHeaders.trim(),
      passFail,
      extraProperties: extraProperties.join(', '),
    };
  }

  static determineReconnectProperty(scenario, item) {
    return scenario === Scenario.BmsCheck ? 'not required' : item.reconnect?._attributes?.count || 'undefined';
  }

  static checkHeaders(item, scenario) {
    let missedHeaders = '';
    let passFail = 'pass';
    const headersRequired = ['X-CORRELATION-ID', 'client_secret', 'x-forwarded-for', 'client_id', 'original_client_id'];

    if ([Scenario.Regular, Scenario.BmsCheck, Scenario.Wrapper].includes(scenario)) {
      if (item['http:headers']?._cdata) {
        headersRequired.forEach((header) => {
          if (!item['http:headers']._cdata.includes(header)) {
            missedHeaders += `${header} `;
            passFail = 'fail';
          }
        });
      } else {
        missedHeaders = 'undefined';
        passFail = 'fail';
      }
    } else if (scenario === 'not confirmed') {
      missedHeaders = 'not confirmed';
      passFail = 'fail';
    } else if (scenario === Scenario.Other) {
      missedHeaders = 'scenario-specific';
    }

    return { missedHeaders, passFail };
  }
}

module.exports = { HttpRequestAnalyzer };