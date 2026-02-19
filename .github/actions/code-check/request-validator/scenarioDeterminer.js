const path = require('path');
const { Scenario } = require('./config');

class ScenarioDeterminer {
  static determineScenario(
    attribute, attributeType, filePath
  ) {
    const fileName = path.basename(filePath);
    if (attributeType === 'path') {
      if (fileName === 'bmscheck.xml') {
        return Scenario.BmsCheck;
      } else if (fileName === 'wrapper.xml') {
        return Scenario.Wrapper;
      }
    }

    return attribute.startsWith('/') || attribute === ''
      ? 'not confirmed'
      : this.determineScenarioByAttribute(attribute);
  }

  static determineScenarioByAttribute(attribute) {
    const prefixes = ['${sapi', '${papi', '${eapi'];
    const securePrefixes = ['${secure::sapi', '${secure::papi', '${secure::eapi'];

    return prefixes.some(prefix => attribute.startsWith(prefix)) ||
      securePrefixes.some(prefix => attribute.startsWith(prefix))
      ? Scenario.Regular : Scenario.Other;
  }
}

module.exports = { ScenarioDeterminer };