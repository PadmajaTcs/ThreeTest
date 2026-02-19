const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');
const { JsonDataSearch } = require('../utils/jsonDataSearch');
const { decode } = require('he');

const JS_INTERPOLATION_REGEX = /\\\(([^)]*)\)/g;        // \( ... )
const MULE_INTERPOLATION_REGEX = /#\[\s*([^\]]*)\s*\]/g; // #[ ... ]
const PAYLOAD_WORD_REGEX = /\bpayload\b/;

function containsPayloadInInterpolations(regex, text) {
  for (const match of String(text).matchAll(regex)) {
    const inside = match[1] || '';
    if (PAYLOAD_WORD_REGEX.test(inside)) return true;
  }
  return false;
}

function unescapeHtmlEntities(value) {
  return decode(String(value));
}

const EMPTY_STRING_LITERALS = ['""', "''", '&quot;&quot;'];

function isEmptyString(value) {
  const rawValue = String(value);
  if (EMPTY_STRING_LITERALS.includes(rawValue)) return true;
  return rawValue.trim() === '';
}

function extractMessageFieldExpression(scriptText) {
  const text = String(scriptText);

  // Find `"message": <expr>` or `'message': <expr>` and capture <expr> up to next , or }
  const messageFieldRegex = /["']message["']\s*:\s*([^,}]+)(?=[,}])/s;

  const match = messageFieldRegex.exec(text);
  return match ? match[1].trim() : null;
}

function isQuotedString(text) {
  const trimmedText = String(text).trim();
  return (
    (trimmedText.startsWith('"') && trimmedText.endsWith('"')) ||
    (trimmedText.startsWith("'") && trimmedText.endsWith("'"))
  );
}

/**
 * Returns true if expression contains dynamic use of `payload`
 * (interpolation or direct reference).
 */
function expressionUsesPayload(expressionText) {
  const sourceText = String(expressionText);
  const quoted = isQuotedString(sourceText);

  // payload inside any interpolation form
  if (containsPayloadInInterpolations(JS_INTERPOLATION_REGEX, sourceText)) return true;
  if (containsPayloadInInterpolations(MULE_INTERPOLATION_REGEX, sourceText)) return true;

  // a fully quoted literal shouldn't count as dynamic usage
  if (quoted) return false;

  // raw direct usage
  if (PAYLOAD_WORD_REGEX.test(sourceText)) return true;

  return false;
}

/**
 * Allow-list for safe payload usage patterns.
 */
function isAllowedPayloadUsage(level, rawMessage, normalizedExpression) {
  // Case 1: if it is a literal string (quoted), allow it
  if (isQuotedString(rawMessage)) return true;

  // Case 2: allow specific ERROR-case pattern
  // exactly: error.errorMessage.payload..message[-1] default error.description
  const allowedErrorExpression =
    /^error\.errorMessage\.payload\.\.message\[-1\]\s+default\s+error\.description$/i;

  if (level === 'ERROR' && allowedErrorExpression.test(normalizedExpression)) {
    return true;
  }

  return false;
}

class LoggerMessageValidator {
  static hasLoggerMessageValidationFailures(changedFilePaths) {
    let hasFailures = false;

    for (const filePath of changedFilePaths) {
      const parsedJson = XmlParser.parseXmlFile(filePath);
      const loggerNodes = JsonDataSearch.findObjectsByTargetAttribute(parsedJson, 'logger');

      loggerNodes.forEach((loggerNode) => {
        const handleNode = (node) => {
          const validationRecord = this.getLoggerMessageValidationError(node, filePath);
          if (validationRecord) {
            core.warning(validationRecord.message);
            hasFailures = true;
          }
        };

        if (Array.isArray(loggerNode)) {
          loggerNode.forEach(handleNode);
        } else if (typeof loggerNode === 'object' && loggerNode !== null) {
          handleNode(loggerNode);
        }
      });
    }

    if (!hasFailures) {
      core.info('No issues found with logger message attributes.');
    }

    return hasFailures;
  }

  static getLoggerMessageValidationError(item, filePath) {
    const attributes = item._attributes || {};
    const requiredAttributes = ['level', 'doc:name', 'doc:id', 'message'];

    const missingAttributes = requiredAttributes.filter(
      (attributeKey) => !(attributeKey in attributes),
    );
    if (missingAttributes.length > 0) {
      return {
        message: `File: ${filePath} (logger) is missing required attribute(s): ${missingAttributes.join(
          ', ',
        )}.`,
      };
    }

    const extraAttributes = Object.keys(attributes).filter(
      (attributeKey) => !requiredAttributes.includes(attributeKey),
    );
    if (extraAttributes.length > 0) {
      return {
        message: `File: ${filePath} (logger doc:name="${attributes['doc:name']}") has extra attribute(s): ${extraAttributes.join(
          ', ',
        )}. Only ${requiredAttributes.join(', ')} are allowed.`,
      };
    }

    const allowedLevels = ['INFO', 'DEBUG', 'ERROR'];
    if (!allowedLevels.includes(attributes.level)) {
      return {
        message: `File: ${filePath} (logger doc:name="${attributes['doc:name']}") has an invalid level "${attributes.level}". Allowed levels: ${allowedLevels.join(
          ', ',
        )}.`,
      };
    }

    const rawMessage = attributes.message;
    if (isEmptyString(rawMessage)) {
      return {
        message: `File: ${filePath} (logger doc:name="${attributes['doc:name']}") has an empty message. Define a non-empty string or expression.`,
      };
    }

    const unescapedMessage = unescapeHtmlEntities(rawMessage).replace(/\s+/g, ' ').trim();
    const messageExpression =
      (extractMessageFieldExpression(unescapedMessage) ?? unescapedMessage).trim();

    if (
      expressionUsesPayload(messageExpression) &&
      !isAllowedPayloadUsage(attributes.level, unescapedMessage, messageExpression)
    ) {
      return {
        message: `File: ${filePath} (logger doc:name="${attributes['doc:name']}") uses payload data in 'message'.
          Do not log payload content. Allowed cases:
          - the literal word "payload" inside quoted text,
          - the ERROR expression "error.errorMessage.payload..message[-1] default error.description".`,
      };
    }

    return null;
  }
}

module.exports = { LoggerMessageValidator };
