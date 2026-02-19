import * as fs from 'fs-extra';
import * as path from 'path';

export class FileProcessor {
  constructor() { }

  async readFile(filePath: string): Promise<string> {
    return await fs.readFile(filePath, 'utf-8');
  }

  async writeFile(filePath: string, content: string): Promise<void> {
    await fs.writeFile(
      filePath, content, 'utf-8'
    );
  }

  collectXmlFilePaths(dir: string, filePaths: string[]): void {
    if (!fs.existsSync(dir)) {
      return;
    }

    fs.readdirSync(dir).forEach((f) => {
      const dirPath = path.join(dir, f);
      const stat = fs.statSync(dirPath);
      if (stat.isDirectory()) {
        this.collectXmlFilePaths(dirPath, filePaths);
      } else if (stat.isFile() && path.extname(dirPath) === '.xml') {
        filePaths.push(dirPath);
      }
    });
  }
  
  getLineNumber(content: string, index: number): number {
    return content.slice(0, index).split('\n').length;
  }
}
