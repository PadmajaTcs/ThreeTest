const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');

class MuleMessageValidator {
  /**
   * Predicate: returns true if any file uses "error.muleMessage".
   * (Behavior identical to previous check().)
   * @param {string[]} changedFiles
   * @returns {boolean} hasFailures
   */
  static hasMuleMessageValidationFailures(changedFiles) {
    let hasFailures = false;

    for (const filePath of changedFiles) {
      const jsonData = XmlParser.parseXmlFile(filePath);
      const references = [];
      MuleMessageValidator.findErrorMuleMessageUsages(jsonData, references);

      if (references.length > 0) {
        references.forEach(ref =>
          core.warning(
            `File: ${filePath} contains usage of "error.muleMessage" in: ${ref.path}`
          )
        );
        hasFailures = true;
      }
    }

    if (!hasFailures) {
      core.info('No usage of "error.muleMessage" found in the changed files.');
    }

    return hasFailures;
  }

  /**
   * TEMP backward-compat wrapper. Prefer hasMuleMessageValidationFailures().
   * @deprecated
   */
  static check(changedFiles) {
    core.notice('MuleMessageValidator.check() is deprecated. Use hasMuleMessageValidationFailures() instead.');
    return this.hasMuleMessageValidationFailures(changedFiles);
  }

  /**
   * Collects references to "error.muleMessage" in the parsed XML JSON tree.
   * (Formerly searchForErrorMuleMessage; logic unchanged.)
   * @param {any} node
   * @param {{path:string, value:any}[]} references
   * @param {string} currentPath
   */
  static findErrorMuleMessageUsages(node, references, currentPath = '') {
    if (!node) return;

    if (typeof node === 'string') {
      if (node.includes('error.muleMessage')) {
        references.push({
          path: currentPath || '(root)',
          value: node,
        });
      }
    } else if (Array.isArray(node)) {
      node.forEach((item, index) => {
        MuleMessageValidator.findErrorMuleMessageUsages(
          item,
          references,
          `${currentPath}[${index}]`
        );
      });
    } else if (typeof node === 'object') {
      Object.keys(node).forEach(key => {
        const child = node[key];
        const path = currentPath ? `${currentPath}.${key}` : key;
        MuleMessageValidator.findErrorMuleMessageUsages(child, references, path);
      });
    }
  }
}

module.exports = { MuleMessageValidator };
