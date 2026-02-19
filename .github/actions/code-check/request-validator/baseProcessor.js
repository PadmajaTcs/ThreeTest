const { createObjectCsvWriter } = require('csv-writer');
const { FileConverter } = require('./fileConverter');

class BaseProcessor {
  constructor(analyzerFunction, csvFilePath, xlsxFilePath, csvHeaders) {
    this.analyzerFunction = analyzerFunction;
    this.csvFilePath = csvFilePath;
    this.xlsxFilePath = xlsxFilePath;
    this.csvHeaders = csvHeaders;
    this.records = [];
  }

  processItem(item, filePath) {
    if (Array.isArray(item)) {
      item.forEach(subItem => this.processItem(subItem, filePath));
    } else if (item._attributes || typeof item === 'object') {
      const record = this.analyzerFunction(item, filePath);
      if (record) {
        this.records.push(record);
      }
    }
  }

  async writeToCsv() {
    const csvWriter = createObjectCsvWriter({
      path: this.csvFilePath,
      header: this.csvHeaders,
    });

    await csvWriter.writeRecords(this.records);
  }

  async generateXlsx() {
    await FileConverter.convertCsvToXlsx(this.csvFilePath, this.xlsxFilePath);
  }

  hasFailures() {
    return this.records.some(record => record.passFail === 'fail');
  }
}

module.exports = { BaseProcessor };
