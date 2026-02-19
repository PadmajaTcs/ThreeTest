const core = require('@actions/core');
const path = require('path');
const fs = require('fs');

class JsonLoggerValidator {
  /**
   * Predicate: returns true if any file contains <json-logger:logger> elements.
   * Logs warnings if found.
   * @param {string[]} xmlFiles
   * @returns {boolean} hasFailures
   */
  static hasJsonLoggerFailures(xmlFiles) {
    let hasJsonLoggerFailures = false;
    const filesWithJsonLogger = this.findFilesWithJsonLogger(xmlFiles);

    if (filesWithJsonLogger.length > 0) {
      hasJsonLoggerFailures = true;
      core.warning(
        `The following files contain <json-logger:logger.../> elements and need transformation:\n${filesWithJsonLogger.join(
          '\n'
        )}`
      );
    } else {
      core.info('No <json-logger:logger.../> elements found in the changed files.');
    }

    return hasJsonLoggerFailures;
  }

  /**
   * TEMP backward-compat wrapper. Prefer hasJsonLoggerFailures().
   * @deprecated
   */
  static check(xmlFiles) {
    core.notice('JsonLoggerValidator.check() is deprecated. Use hasJsonLoggerFailures() instead.');
    return this.hasJsonLoggerFailures(xmlFiles);
  }

  /**
   * Utility: returns a list of files that contain <json-logger:logger>.
   * @param {string[]} files
   * @returns {string[]} filesWithJsonLogger
   */
  static findFilesWithJsonLogger(files) {
    const foundFiles = [];
    for (const file of files) {
      const filePath = path.join(process.cwd(), file);
      if (fs.existsSync(filePath) && fs.lstatSync(filePath).isFile()) {
        const fileContent = fs.readFileSync(filePath, 'utf-8');
        if (fileContent.includes('<json-logger:logger')) {
          foundFiles.push(file);
        }
      }
    }
    return foundFiles;
  }
}

module.exports = { JsonLoggerValidator };
