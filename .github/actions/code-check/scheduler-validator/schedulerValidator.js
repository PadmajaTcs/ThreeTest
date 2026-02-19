const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');

class SchedulerValidator {
  static hasFailures = false;
  static warnings = [];

  static validate(xmlFilePaths) {
    this.hasFailures = false;
    this.warnings = [];

    for (const filePath of xmlFilePaths) {
      const jsonData = XmlParser.parseXmlFile(filePath);
      const muleObject = jsonData['mule'];

      if (!muleObject) {
        continue;
      }

      this.validateMuleObject(muleObject, filePath);
    }

    if (this.warnings.length > 0) {
      this.warnings.forEach(warning => core.warning(warning));
    } else {
      core.info('No <scheduler> validation issues found.');
    }

    return this.hasFailures;
  }

  static validateMuleObject(muleObject, filePath) {
    const flows = muleObject['flow'];
    if (!flows) {
      return;
    }

    const flowArray = Array.isArray(flows) ? flows : [flows];
    flowArray.forEach(flow => this.validateFlow(flow, filePath));
  }

  static validateFlow(flow, filePath) {
    const flowName = flow._attributes?.name || 'Unnamed Flow';

    if (!('scheduler' in flow)) {
      return;
    }

    const issues = [];

    if (!flow._attributes?.maxConcurrency) {
      issues.push(
        `<flow> name="${flowName}" is missing 'maxConcurrency' attribute.`
      );
    }

    const hasRequiredSetVariable = this.containsSetVariable(flow, 'globalconfigvariable');
    if (!hasRequiredSetVariable) {
      issues.push(
        `<flow> name="${flowName}" is missing an <ee:transform> with <ee:set-variable variableName="globalconfigvariable">.`
      );
    }

    const hasRequiredWhen = this.containsWhenExpression(flow, '#[vars.globalconfigvariable');
    if (!hasRequiredWhen) {
      issues.push(
        `<flow> name="${flowName}" is missing a <choice> with a <when> expression starting with '#[vars.globalconfigvariable'.`
      );
    }

    if (issues.length > 0) {
      issues.forEach(issue => this.warnings.push(`File: ${filePath} - ${issue}`));
      this.hasFailures = true;
    }
  }

  static processItem(item, callback) {
    if (Array.isArray(item)) {
      item.forEach(subItem => this.processItem(subItem, callback));
    } else if (item && typeof item === 'object') {
      callback(item);
      Object.values(item).forEach(value => this.processItem(value, callback));
    }
  }

  static containsSetVariable(flow, variableName) {
    let found = false;
    this.processItem(flow, item => {
      const setVariable = item['ee:set-variable']?._attributes;
      if (setVariable?.variableName === variableName) {
        found = true;
      }
    });
    return found;
  }

  static containsWhenExpression(flow, expressionStart) {
    let found = false;
    this.processItem(flow, item => {
      const whenExpression = item['when']?._attributes?.expression?.trim();
      if (whenExpression?.startsWith('#[vars.globalconfigvariable') ||
        whenExpression?.startsWith('#[(vars.globalconfigvariable')) {
        found = true;
      }
    });
    return found;
  }
}

module.exports = { SchedulerValidator };
