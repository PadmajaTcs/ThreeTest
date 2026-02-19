const { ScenarioDeterminer } = require('../scenarioDeterminer');
const { AnalyzerUtils } = require('../analyzerUtils');
const { Scenario } = require('../config');
const { HttpStreamingValidator } = require('../../httpStreamingValidator/httpStreamingValidator');

class HttpRequestConfigAnalyzer {
  static analyzeHttpRequestConfigAttributes(
    item, filePath
  ) {
    const name = item._attributes.name || 'undefined';
    const docName = item._attributes['doc:name'] || 'undefined';
    const docId = item._attributes['doc:id'] || 'undefined';
    const basePath = item._attributes.basePath || 'undefined';
    const responseTimeout = item._attributes.responseTimeout || 'undefined';
    const host = item['http:request-connection']?._attributes?.host || 'undefined';
    const protocol = item['http:request-connection']?._attributes?.protocol || 'undefined';
    const port = item['http:request-connection']?._attributes?.port || 'undefined';
    const scenario = ScenarioDeterminer.determineScenario(
      host, 'host', filePath
    );

    const tlsContext = HttpRequestConfigAnalyzer.determineTlsContext(item, scenario);
    let passFail = HttpRequestConfigAnalyzer.determineTlsContextPassFail(scenario, tlsContext);
    const extraProperties = HttpRequestConfigAnalyzer.checkExtraProperties(item);

    if (extraProperties) {
      passFail = 'fail';
    }

    const hardcodedAttributes = AnalyzerUtils.checkForHardcodedValues({
      basePath,
      responseTimeout,
      host,
      port,
    });

    const requiredProps = { name, 'doc:name': docName, 'doc:id': docId, basePath, responseTimeout, host, protocol, port };
    passFail = AnalyzerUtils.validateRequiredProps(requiredProps, passFail, hardcodedAttributes);

    const streamingResult = HttpStreamingValidator.isStreamingEnabledOnItem(item) ? 'present' : 'fail';

    return {
      file: filePath,
      scenario,
      name,
      docName,
      docId,
      basePath,
      responseTimeout,
      host,
      protocol,
      port,
      tlsContext,
      hardcodedAttributes: hardcodedAttributes.join(', '),
      extraProperties,
      streaming: streamingResult,
      passFail,
    };
  }

  static determineTlsContext(item, scenario) {
    const hasTlsContext = 'tls:context' in (item['http:request-connection'] || {});

    switch (scenario) {
      case Scenario.Regular:
        return hasTlsContext ? 'present' : 'undefined';

      case Scenario.Other:
        return hasTlsContext ? 'not confirmed' : 'not needed';

      case 'not confirmed':
        return 'not confirmed';

      default:
        return 'undefined';
    }
  }

  static determineTlsContextPassFail(scenario, tlsContext) {
    if (scenario === Scenario.Regular && tlsContext !== 'present') {
      return 'fail';
    }

    if (scenario === Scenario.Other && tlsContext === 'not confirmed') {
      return 'fail';
    }

    if (scenario === 'not confirmed') {
      return 'fail';
    }

    return 'pass';
  }

  static checkExtraProperties(item) {
    const expectedProps = ['name', 'doc:id', 'doc:name', 'basePath', 'responseTimeout'];
    const expectedConnectionProps = ['protocol', 'host', 'port', 'streamResponse', 'streaming'];
    const actualProps = Object.keys(item._attributes).concat(
      Object.keys(item['http:request-connection']?._attributes || {})
    );
    return AnalyzerUtils.findExtraProperties(actualProps, expectedProps.concat(expectedConnectionProps)).join(', ');
  }
}

module.exports = { HttpRequestConfigAnalyzer };