export interface LoggerStats {
  totalReplaced: number;
  updatedExistingLoggers: number;
  showPayloadTrue: number;
  showPayloadFalse: number;
  messageExpression: number;
  messageLiteral: number;
  messagesWithLiteral: string[];
}