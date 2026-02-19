const core = require('@actions/core');
const { HttpRequestProcessor } = require('./http-request/httpRequestProcessor');
const { HttpRequestConfigProcessor } = require('./http-request-config/httpRequestConfigProcessor');
const { SftpConfigProcessor } = require('./sftp-config/sftpConfigProcessor');
const { JsonDataSearch } = require('../utils/jsonDataSearch');
const {
  HTTP_REQUEST_ATTRIBUTE,
  HTTP_REQUEST_CONFIG_ATTRIBUTE,
  SFTP_CONFIG_ATTRIBUTE,
} = require('./config');

class AnalysisRunner {
  static async analyse(changedFiles) {
    const httpRequestProcessor = new HttpRequestProcessor();
    const httpRequestConfigProcessor = new HttpRequestConfigProcessor();
    const sftpConfigProcessor = new SftpConfigProcessor();
    let foundTargetElements = false;

    for (const filePath of changedFiles) {
      const httpRequestItems = JsonDataSearch.searchInJsonFile(filePath, HTTP_REQUEST_ATTRIBUTE);
      const httpRequestConfigItems = JsonDataSearch.searchInJsonFile(filePath, HTTP_REQUEST_CONFIG_ATTRIBUTE);
      const sftpConfigItems = JsonDataSearch.searchInJsonFile(filePath, SFTP_CONFIG_ATTRIBUTE);

      if (
        httpRequestItems.length > 0 ||
        httpRequestConfigItems.length > 0 ||
        sftpConfigItems.length > 0
      ) {
        foundTargetElements = true;
        httpRequestItems.forEach((item) => {
          httpRequestProcessor.processItem(item, filePath);
        });
        httpRequestConfigItems.forEach((item) => {
          httpRequestConfigProcessor.processItem(item, filePath);
        });
        sftpConfigItems.forEach((item) => {
          sftpConfigProcessor.processItem(item, filePath);
        });
      }
    }

    if (!foundTargetElements) {
      core.info(
        `No 'http:request', 'http:request-config', or 'sftp:config' elements found in the changed XML files.`
      );
      return false;
    }

    let hasFailures = false;

    if (httpRequestProcessor.records.length > 0) {
      await httpRequestProcessor.writeToCsv();
      await httpRequestProcessor.generateXlsx();

      const hasHttpRequestFailures = httpRequestProcessor.hasFailures();
      hasFailures = hasFailures || hasHttpRequestFailures;

      if (hasHttpRequestFailures) {
        core.warning(
          "'<http:request.../>' validation failed. See the analysis results in the generated file for details."
        );
      }
    }

    if (httpRequestConfigProcessor.records.length > 0) {
      await httpRequestConfigProcessor.writeToCsv();
      await httpRequestConfigProcessor.generateXlsx();

      const hasHttpRequestConfigFailures = httpRequestConfigProcessor.hasFailures();
      hasFailures = hasFailures || hasHttpRequestConfigFailures;

      if (hasHttpRequestConfigFailures) {
        core.warning(
          "'<http:request-config.../>' validation failed. See the analysis results in the generated file for details."
        );
      }
    }

    if (sftpConfigProcessor.records.length > 0) {
      await sftpConfigProcessor.writeToCsv();
      await sftpConfigProcessor.generateXlsx();

      const hasSftpConfigFailures = sftpConfigProcessor.hasFailures();
      hasFailures = hasFailures || hasSftpConfigFailures;

      if (hasSftpConfigFailures) {
        core.warning(
          "'<sftp:config.../>' validation failed. See the analysis results in the generated file for details."
        );
      }
    }

    return hasFailures;
  }
}

module.exports = { AnalysisRunner };
