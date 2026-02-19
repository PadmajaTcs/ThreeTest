import * as path from 'path';
import { FileProcessor } from './fileProcessor';
import { LoggerTransformer } from './transformer';
import { ExcelLogger } from './excelLogger';
import { LoggerStats } from './interfaces';

const baseDirectory = path.resolve(__dirname, '../../../..'); 
const rootFolders = ['Process-API', 'System-API', 'Experience-API'];

const fileProcessor = new FileProcessor();
const loggerTransformer = new LoggerTransformer();
const excelLogger = new ExcelLogger();

export class LoggerProcessor {
  constructor(
    private baseDirectory: string,
    private rootFolders: string[],
    private fileProcessor: FileProcessor,
    private loggerTransformer: LoggerTransformer,
    private excelLogger: ExcelLogger
  ) {}

  async processXmlFiles(): Promise<void> {
    const fileProcessingPromises: Promise<void>[] = [];

    for (const rootFolder of this.rootFolders) {
      const srcFolder = path.join(
        this.baseDirectory, rootFolder, 'src'
      );
      const xmlFilePaths: string[] = [];
      this.fileProcessor.collectXmlFilePaths(srcFolder, xmlFilePaths);

      for (const filePath of xmlFilePaths) {
        const promise = this.processSingleXmlFile(filePath);
        fileProcessingPromises.push(promise);
      }
    }

    await Promise.all(fileProcessingPromises);

    await this.excelLogger.save(path.join(this.baseDirectory, 'logger_transformations.xlsx'));
    this.outputTransformationStatistics(this.loggerTransformer.getStats());
  }

  private async processSingleXmlFile(filePath: string): Promise<void> {
    const xmlContent = await this.fileProcessor.readFile(filePath);

    let result = xmlContent;
    let modified = false;

    const updatedLoggerContent = this.processStandardLoggerElements(result, filePath);
    if (updatedLoggerContent !== result) {
      result = updatedLoggerContent;
      modified = true;
    }

    const updatedJsonLoggerContent = this.processJsonLoggerElements(result, filePath);
    if (updatedJsonLoggerContent !== result) {
      result = updatedJsonLoggerContent;
      modified = true;
    }

    if (modified) {
      await this.fileProcessor.writeFile(filePath, result);
    }
  }

  private processStandardLoggerElements(xmlContent: string, filePath: string): string {
    const standardLoggerRegex = /<\s*logger\b([^>]*)\/>/gi;
    let result = '';
    let lastIndex = 0;
    let modified = false;

    let match: RegExpExecArray | null;
    while ((match = standardLoggerRegex.exec(xmlContent)) !== null) {
      const start = match.index;
      const end = standardLoggerRegex.lastIndex;
      const lineNumber = this.fileProcessor.getLineNumber(xmlContent, start);

      const sourceSection = match[0];
      const newSection = this.loggerTransformer.updateExistingLogger(sourceSection);

      if (newSection) {
        this.excelLogger.logTransformation(
          path.relative(this.baseDirectory, filePath), lineNumber, sourceSection, newSection
        );
        result += xmlContent.substring(lastIndex, start) + newSection;
        modified = true;
      } else {
        result += xmlContent.substring(lastIndex, start) + sourceSection;
      }

      lastIndex = end;
    }

    result += xmlContent.substring(lastIndex);

    return modified ? result : xmlContent;
  }

  private processJsonLoggerElements(xmlContent: string, filePath: string): string {
    const jsonLoggerRegex = /<\s*json-logger:logger\b([^>]*)\/>|<\s*json-logger:logger\b([^>]*)>([\s\S]*?)<\/\s*json-logger:logger\s*>/gi;
    let result = '';
    let lastIndex = 0;
    let modified = false;

    let match: RegExpExecArray | null;
    while ((match = jsonLoggerRegex.exec(xmlContent)) !== null) {
      const start = match.index;
      const end = jsonLoggerRegex.lastIndex;
      const lineNumber = this.fileProcessor.getLineNumber(xmlContent, start);

      const sourceSection = match[0];
      const newSection = match[3]
        ? this.loggerTransformer.transformJsonLoggerElement(sourceSection)
        : this.loggerTransformer.transformJsonLoggerElement(sourceSection); 

      if (newSection) {
        this.excelLogger.logTransformation(
          path.relative(this.baseDirectory, filePath), lineNumber, sourceSection, newSection
        );
        result += xmlContent.substring(lastIndex, start) + newSection;
        modified = true;
      } else {
        result += xmlContent.substring(lastIndex, start) + sourceSection;
      }

      lastIndex = end;
    }

    result += xmlContent.substring(lastIndex);

    return modified ? result : xmlContent;
  }

  private outputTransformationStatistics(stats: LoggerStats): void {
    console.log('Transformation Statistics:');
    console.log(`Total <json-logger:logger> replaced: ${stats.totalReplaced}`);
    console.log(`Total existing <logger> updated: ${stats.updatedExistingLoggers}`);
    console.log(`Total with showPayload="true": ${stats.showPayloadTrue}`);
    console.log(`Total with showPayload="false": ${stats.showPayloadFalse}`);
    console.log(`Messages with expression (#[]): ${stats.messageExpression}`);
    console.log(`Messages with literal: ${stats.messageLiteral}`);
  }
}

const loggerProcessor = new LoggerProcessor(
  baseDirectory,
  rootFolders,
  fileProcessor,
  loggerTransformer,
  excelLogger
);

loggerProcessor.processXmlFiles().catch((error) => {
  console.error('An error occurred during processing:', error);
});

