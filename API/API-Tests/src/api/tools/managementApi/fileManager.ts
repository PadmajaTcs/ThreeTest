import fs from 'fs';
import path from 'path';
import ExcelJS from 'exceljs';
import { parse } from 'csv-parse/sync';
import { createObjectCsvWriter } from 'csv-writer';

export class FileManager {
  static async writeToCsv(
    fileName: string, csvData, outputDirectory: string, headers
  ) {
    const csvWriter = createObjectCsvWriter({
      path: `${outputDirectory}/${fileName}`,
      header: headers
    });

    await csvWriter.writeRecords(csvData)
      .then(() => console.log(`${fileName} was written successfully`));
  }

  static async generateExcelFromCsvFiles(directoryPath: string, outputPath: string) {
    const workbook = new ExcelJS.Workbook();
    const files = fs.readdirSync(directoryPath);
    const csvFiles = files.filter(file => path.extname(file) === '.csv');
    for (const fileName of csvFiles) {
      const filePath = path.join(directoryPath, fileName);
      const sheetName = fileName.split('.csv')[0].split('_').slice(0, -1).join('_');
      const worksheet = workbook.addWorksheet(sheetName);
      const csvContent = fs.readFileSync(filePath, 'utf8');
      const records = parse(csvContent, { relax_column_count: true });
      records.forEach(record => {
        worksheet.addRow(Object.values(record));
      });
    }
    
    await workbook.xlsx.writeFile(outputPath);
    console.log(`Excel file has been created at ${outputPath}`);
  }
}