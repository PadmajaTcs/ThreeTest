const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');

class AsDateValidator {
  /**
   * Predicate: returns true if any file has date validation failures.
   * @param {string[]} xmlFiles
   * @returns {boolean} hasFailures
   */
  static hasDateValidationFailures(xmlFiles) {
    let hasFailures = false;

    for (const file of xmlFiles) {
      try {
        const findings = this.analyzeDateValidationInFile(file);

        if (findings.invalid.length > 0) {
          hasFailures = true;
          core.warning(`Date validation failures in ${file}:`);
          findings.invalid.forEach(variable => {
            core.warning(`- Variable '${variable}' is missing required date validation expression`);
          });
          core.warning('Variables with "date" in their name inside try blocks must include one of the following validation expressions:');
          core.warning('1. fun validateDate(d) = if (d == d as Date {format: "yyyy-MM-dd"} as String {format: "yyyy-MM-dd"} ) d else fail("Invalid date")');
          core.warning('2. fun validateDate(d) = if (d == d as DateTime {format: "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"} as String {format: "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"} ) d else fail("Invalid date")');
        } else if (findings.valid.length > 0) {
          core.info(`Found ${findings.valid.length} properly validated date variables in try blocks in ${file}`);
        }

        if (findings.excluded.length > 0) {
          core.info(`Excluded ${findings.excluded.length} variables from date validation in ${file}`);
          if (process.env.DEBUG) {
            findings.excluded.forEach(variable => core.info(`  - Excluded: ${variable}`));
          }
        }

        if (findings.outside.length > 0 && process.env.DEBUG) {
          core.info(`Skipped ${findings.outside.length} date variables outside try blocks in ${file}`);
          findings.outside.forEach(variable => core.info(`  - Outside try: ${variable}`));
        }
      } catch (error) {
        core.warning(`Error validating date variables in ${file}: ${error.message}`);
      }
    }

    return hasFailures;
  }

  /**
   * TEMP backward-compat wrapper. Prefer hasDateValidationFailures().
   * @deprecated
   */
  static check(xmlFiles) {
    core.notice('AsDateValidator.check() is deprecated. Use hasDateValidationFailures() instead.');
    return this.hasDateValidationFailures(xmlFiles);
  }

  /**
   * Analyze a single file and return categorized findings.
   * @param {string} filePath
   * @returns {{valid:string[], invalid:string[], excluded:string[], outside:string[]}}
   */
  static analyzeDateValidationInFile(filePath) {
    const findings = { valid: [], invalid: [], excluded: [], outside: [] };

    try {
      const parsedXml = XmlParser.parseXmlFile(filePath);
      this.collectFindingsFromMuleXml(parsedXml, findings);
    } catch (error) {
      core.warning(`Error parsing XML in ${filePath}: ${error.message}`);
    }

    return findings;
  }

  static collectFindingsFromMuleXml(muleXml, findings) {
    if (!muleXml || !muleXml.mule) return;
    this.traverseTryElements(muleXml.mule, findings);
  }

  static traverseTryElements(node, findings) {
    if (!node || typeof node !== 'object') return;

    if (
      node._attributes &&
      (node._attributes['doc:name'] === 'Try' || node._attributes.name === 'Try')
    ) {
      this.collectDateVariables(node, findings, true);
    } else {
      this.collectDateVariables(node, findings, false);
      for (const key in node) {
        if (key === '_attributes' || key === '_cdata' || key === '_text') continue;
        const child = node[key];
        if (Array.isArray(child)) {
          child.forEach(item => this.traverseTryElements(item, findings));
        } else {
          this.traverseTryElements(child, findings);
        }
      }
    }
  }

  static isExcludedVariableName(variableName) {
    const lowerName = variableName.toLowerCase();
    const exclusionTerms = ['update', 'datetime'];
    return exclusionTerms.some(term => lowerName.includes(term));
  }

  static collectDateVariables(node, findings, insideTry) {
    if (!node || typeof node !== 'object') return;

    if (
      node._attributes &&
      node._attributes.variableName &&
      node._attributes.variableName.toLowerCase().includes('date')
    ) {
      const variableName = node._attributes.variableName;

      if (this.isExcludedVariableName(variableName)) {
        findings.excluded.push(variableName);
      } else if (!insideTry) {
        findings.outside.push(variableName);
      } else {
        const content = node._cdata || node._text || '';

        // Accepted validation formats
        const dateValidation =
          'fun validateDate(d) = if (d == d as Date {format: "yyyy-MM-dd"} as String {format: "yyyy-MM-dd"} ) d else fail("Invalid date")';
        const dateTimeValidation =
          'fun validateDate(d) = if (d == d as DateTime {format: "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"} as String {format: "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"} ) d else fail("Invalid date")';

        if (content.includes(dateValidation) || content.includes(dateTimeValidation)) {
          findings.valid.push(variableName);
        } else {
          findings.invalid.push(variableName);
        }
      }
    }

    for (const key in node) {
      if (key === '_attributes' || key === '_cdata' || key === '_text') continue;
      const child = node[key];
      if (Array.isArray(child)) {
        child.forEach(item => this.collectDateVariables(item, findings, insideTry));
      } else {
        this.collectDateVariables(child, findings, insideTry);
      }
    }
  }
}

module.exports = { AsDateValidator };
