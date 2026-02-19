const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');
const { JsonDataSearch } = require('../utils/jsonDataSearch');

class CorrelationIdValidator {
  /**
   * Predicate: returns true if any file has improper "X-CORRELATION-ID" assignments.
   * @param {string[]} changedFiles
   * @returns {boolean} hasFailures
   */
  static hasCorrelationIdValidationFailures(changedFiles) {
    let hasFailures = false;

    for (const filePath of changedFiles) {
      let muleObject;
      try {
        const jsonData = XmlParser.parseXmlFile(filePath);
        muleObject = jsonData['mule'];
      } catch (err) {
        core.warning(`Failed to parse XML for correlation ID validation in ${filePath}: ${err.message}`);
        continue;
      }

      const httpRequestItems = JsonDataSearch.findObjectsByTargetAttribute(
        muleObject,
        'http:request'
      );

      httpRequestItems.forEach(httpRequestItem => {
        if (Array.isArray(httpRequestItem)) {
          httpRequestItem.forEach(item => {
            const record = this.detectImproperCorrelationIdAssignment(item, filePath);
            if (record) {
              core.warning(record.message);
              hasFailures = true;
            }
          });
        } else if (typeof httpRequestItem === 'object' && httpRequestItem !== null) {
          const record = this.detectImproperCorrelationIdAssignment(httpRequestItem, filePath);
          if (record) {
            core.warning(record.message);
            hasFailures = true;
          }
        }
      });
    }

    if (!hasFailures) {
      core.info('No improper assignments to "X-CORRELATION-ID" were found in the XML files.');
    }

    return hasFailures;
  }

  /**
   * TEMP backward-compat wrapper. Prefer hasCorrelationIdValidationFailures().
   * @deprecated
   */
  static check(changedFiles) {
    core.notice('CorrelationIdValidator.check() is deprecated. Use hasCorrelationIdValidationFailures() instead.');
    return this.hasCorrelationIdValidationFailures(changedFiles);
  }

  /**
   * Returns a warning record if the item assigns X-CORRELATION-ID incorrectly; otherwise null.
   * @param {object} item
   * @param {string} filePath
   * @returns {{message: string} | null}
   */
  static detectImproperCorrelationIdAssignment(item, filePath) {
    if (item['http:headers'] && item['http:headers']._cdata) {
      const cdataContent = item['http:headers']._cdata;
      const problematicPatterns = [
        /"X-CORRELATION-ID"\s*:\s*'correlationId'/,
        /"X-CORRELATION-ID"\s*:\s*"correlationId"/,
      ];

      const hasProblematicAssignment = problematicPatterns.some(pattern => pattern.test(cdataContent));

      if (hasProblematicAssignment) {
        const name = item._attributes?.['doc:name'] || 'undefined';
        return {
          message: `File: ${filePath} (http:request doc:name="${name}") contains an improper assignment to "X-CORRELATION-ID" in http:headers.`,
        };
      }
    }
    return null;
  }
}

module.exports = { CorrelationIdValidator };
