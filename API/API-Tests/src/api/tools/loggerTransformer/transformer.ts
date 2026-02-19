import { LoggerStats } from './interfaces';

export class LoggerTransformer {
  private loggerStats: LoggerStats;

  constructor() {
    this.resetStats();
  }

  private resetStats(): void {
    this.loggerStats = {
      totalReplaced: 0,
      updatedExistingLoggers: 0,
      showPayloadTrue: 0,
      showPayloadFalse: 0,
      messageExpression: 0,
      messageLiteral: 0,
      messagesWithLiteral: [],
    };
  }

  transformJsonLoggerElement(element: string): string | null {
    const attributes = this.extractAttributes(element);

    if (this.isJsonLoggerElement(element)) {
      this.loggerStats.totalReplaced++;

      this.removeUnwantedAttributes(attributes);

      const showPayload = attributes['showPayload'];
      delete attributes['showPayload'];

      return this.buildSelfClosingTransformedLogger(attributes, showPayload);
    }

    return null;
  }

  private removeUnwantedAttributes(attributes: { [key: string]: string }): void {
    const unwantedAttributes = ['response', 'tracePoint', 'systemID'];
    unwantedAttributes.forEach(attr => delete attributes[attr]);
  }

  private buildSelfClosingTransformedLogger(attributes: { [key: string]: string }, showPayload: string | undefined): string {
    let newElement = '<logger';

    newElement += this.buildLevelAttribute(attributes);
    newElement += this.buildDocAttributes(attributes);

    this.updateShowPayloadStats(showPayload);

    const messageValue = this.handleMessage(attributes['message'], showPayload);
    newElement += ` message="${messageValue}"`;
    newElement += this.addRemainingAttributes(attributes);

    return `${newElement} />`;
  }

  private isJsonLoggerElement(element: string): boolean {
    return element.startsWith('<json-logger:logger');
  }

  updateExistingLogger(element: string): string | null {
    const attributes = this.extractAttributes(element);
    const messageUpdated = this.updateMessage(attributes);

    if (messageUpdated) {
      return this.buildUpdatedLoggerElement(attributes);
    }

    return null;
  }

  private updateMessage(attributes: { [key: string]: string }): boolean {
    let updated = false;

    if (attributes['message'] && !this.isProperMessageFormat(attributes['message'])) {
      this.loggerStats.messageLiteral++;
      this.loggerStats.updatedExistingLoggers++;
      attributes['message'] = this.handleMessage(attributes['message'], 'false');
      updated = true;
    }

    if (!attributes['message']) {
      this.loggerStats.updatedExistingLoggers++;
      attributes['message'] = this.getDefaultMessage();
      updated = true;
    }

    return updated;
  }

  private getDefaultMessage(): string {
    return `#[%dw 2.0&#10;output application/json&#10;&#45;&#45;-&#10;{&#10;'correlationId': correlationId, &#10;'payload': &quot;&quot;, &#10;'message': &quot;&quot; &#10;}]`;
  }

  private buildUpdatedLoggerElement(attributes: { [key: string]: string }): string {
    let newElement = '<logger';

    const levelValue = attributes['level'] || 'INFO';
    delete attributes['level'];
    newElement += ` level="${levelValue}"`;

    newElement += this.buildDocAttributes(attributes);
    newElement += ` message="${attributes['message']}"`;
    newElement += this.addRemainingAttributes(attributes);

    return `${newElement} />`;
  }

  private isProperMessageFormat(message: string): boolean {
    return message.startsWith('#[{') && message.includes("'message':");
  }

  private handleMessage(message: string | undefined, showPayload: string | undefined): string {
    const payloadValue = this.getPayloadValue(showPayload);
    const messageType = this.getMessageType(message);

    if (messageType === 'expression') {
      const transformedMessage = this.transformExpressionMessage(message || '');
      this.loggerStats.messageExpression++;
      return this.buildDataWeaveMessage(payloadValue, transformedMessage);
    } else {
      const transformedMessage = this.transformLiteralMessage(message || '');
      this.loggerStats.messageLiteral++;
      return this.buildDataWeaveMessage(
        payloadValue, transformedMessage, true
      );
    }
  }

  private getPayloadValue(showPayload: string | undefined): string {
    return showPayload === 'true' ? 'payload default ""' : '""';
  }

  private getMessageType(message: string | undefined): 'expression' | 'literal' {
    const startsWithExpressionPattern = /^(&quot;|['"])?#\[/;
    return message && startsWithExpressionPattern.test(message) ? 'expression' : 'literal';
  }

  private transformExpressionMessage(message: string): string {
    let transformedMessage = this.removeExpressionDelimiters(message);
    return this.containsQuotes(transformedMessage) ? this.escapeQuotes(transformedMessage) : transformedMessage;
  }

  private transformLiteralMessage(message: string): string {
    let escapedMessage = this.escapeQuotes(message);
    return this.isDoubleQuoted(escapedMessage) ? this.removeOuterQuotes(escapedMessage) : escapedMessage;
  }

  private removeExpressionDelimiters(message: string): string {
    return message.replace(/^(&quot;|['"])?#\[/, '').slice(0, -1).trim();
  }

  private isDoubleQuoted(message: string): boolean {
    return /^&quot;(.*)&quot;$/.test(message);
  }

  private removeOuterQuotes(message: string): string {
    return message.slice(6, -6);
  }

  private buildDataWeaveMessage(
    payloadValue: string, message: string, isLiteral = false
  ): string {
    const messageContent = isLiteral ? `&quot;${message}&quot;` : message;
    return `#[%dw 2.0&#10;output application/json&#10;&#45;&#45;-&#10;{&#10;'correlationId': correlationId, &#10;'payload': ${this.escapeQuotes(payloadValue)}, &#10;'message': ${messageContent} &#10;}]`;
  }

  private containsQuotes(message: string): boolean {
    return message.includes('&quot;') || message.includes('"') || message.includes("'");
  }

  private extractAttributes(element: string): { [key: string]: string } {
    const attrRegex = /([\w:-]+)\s*=\s*(['"])(.*?)\2/g;
    let match: RegExpExecArray | null;
    const attributes: { [key: string]: string } = {};

    while ((match = attrRegex.exec(element)) !== null) {
      attributes[match[1]] = match[3];
    }
    return attributes;
  }

  private buildLevelAttribute(attributes: { [key: string]: string }): string {
    if (attributes['logType']) {
      return ` level="${attributes['logType']}"`;
    } else if (attributes['level']) {
      return ` level="${attributes['level']}"`;
    }
    return ` level="INFO"`;
  }

  private buildDocAttributes(attributes: { [key: string]: string }): string {
    let result = '';
    if (attributes['doc:name']) {
      result += ` doc:name="${attributes['doc:name']}"`;
    }
    if (attributes['doc:id']) {
      result += ` doc:id="${attributes['doc:id']}"`;
    }
    return result;
  }

  private addRemainingAttributes(attributes: { [key: string]: string }): string {
    let result = '';
    for (const attrName in attributes) {
      if (!['config-ref', 'logType', 'message', 'doc:name', 'doc:id'].includes(attrName)) {
        result += ` ${attrName}="${attributes[attrName]}"`;
      }
    }
    return result;
  }

  private updateShowPayloadStats(showPayload: string | undefined): void {
    if (showPayload === 'true') {
      this.loggerStats.showPayloadTrue++;
    } else if (showPayload === 'false') {
      this.loggerStats.showPayloadFalse++;
    }
  }

  private escapeQuotes(value: string): string {
    return value.replace(/"/g, '&quot;').replace(/'/g, '&quot;');
  }

  getStats(): LoggerStats {
    return this.loggerStats;
  }
}
