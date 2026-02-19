class AnalyzerUtils {
  static findExtraProperties(actualProps, expectedProps) {
    return actualProps.filter(prop => !expectedProps.includes(prop));
  }

  static checkForHardcodedValues(attributes, allowedPrefixes = ['${']) {
    const hardcoded = [];
    for (const [key, value] of Object.entries(attributes)) {
      if (
        value !== 'undefined' &&
        !allowedPrefixes.some(prefix => value.startsWith(prefix))
      ) {
        hardcoded.push(key);
      }
    }
    return hardcoded;
  }

  static validateRequiredProps(requiredProps, passFail = 'pass', hardcodedAttributes = []) {
    for (const [key, value] of Object.entries(requiredProps)) {
      if (value !== 'undefined' && typeof value === 'string' && value.trim() === '') {
        return 'fail';
      }
    }

    if (hardcodedAttributes && hardcodedAttributes.length > 0) {
      return 'fail';
    }

    return passFail;
  }
}

module.exports = { AnalyzerUtils };