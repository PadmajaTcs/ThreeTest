const fs = require('fs');
const ExcelJS = require('exceljs');
const { parse } = require('csv-parse/sync');

class FileConverter {
  static convertCsvToXlsx(csvFilePath, xlsxFilePath) {
    const csvContent = fs.readFileSync(csvFilePath, 'utf8');
    const records = parse(csvContent);
    const workbook = new ExcelJS.Workbook();
    const worksheet = workbook.addWorksheet('Analysis');

    records.forEach(record => {
      worksheet.addRow(Object.values(record));
    });

    return workbook.xlsx.writeFile(xlsxFilePath);
  }
}

module.exports = { FileConverter };