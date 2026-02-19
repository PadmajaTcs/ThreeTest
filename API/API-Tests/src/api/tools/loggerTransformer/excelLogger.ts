import * as ExcelJS from 'exceljs';

export class ExcelLogger {
  private workbook: ExcelJS.Workbook;
  private worksheet: ExcelJS.Worksheet;

  constructor() {
    this.workbook = new ExcelJS.Workbook();
    this.worksheet = this.workbook.addWorksheet('Logger Transformations');

    this.worksheet.columns = [
      { header: 'File Name', key: 'fileName', width: 30 },
      { header: 'Line Number', key: 'lineNumber', width: 15 },
      { header: 'Source Section', key: 'sourceSection', width: 50 },
      { header: 'New Section', key: 'newSection', width: 50 }
    ];
  }

  logTransformation(
    fileName: string, lineNumber: number, sourceSection: string, newSection: string
  ): void {
    this.worksheet.addRow({
      fileName,
      lineNumber,
      sourceSection: sourceSection.replace(/\n/g, ' ').trim(),
      newSection: newSection.replace(/\n/g, ' ').trim()
    });
  }

  async save(filePath: string): Promise<void> {
    await this.workbook.xlsx.writeFile(filePath);
  }
}
