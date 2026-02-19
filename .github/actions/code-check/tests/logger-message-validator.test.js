const { LoggerMessageValidator } = require(
    '../json-logger-validator/loggerMessageValidator'
);

jest.mock('../utils/xmlParser', () => ({
    XmlParser: { parseXmlFile: jest.fn() },
}));
jest.mock('../utils/jsonDataSearch', () => ({
    JsonDataSearch: { findObjectsByTargetAttribute: jest.fn() },
}));
jest.mock('@actions/core', () => ({
    info: jest.fn(),
    warning: jest.fn(),
    error: jest.fn(),
    notice: jest.fn(),
}));

const { XmlParser } = require('../utils/xmlParser');
const { JsonDataSearch } = require('../utils/jsonDataSearch');
const core = require('@actions/core');

describe('LoggerMessageValidator (message empty / payload usage only)', () => {
    beforeEach(() => {
        jest.clearAllMocks();
    });

    function makeLogger(attrs) {
        return { _attributes: attrs };
    }

    test('flags missing required attributes', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({ level: 'INFO', 'doc:name': 'A', 'doc:id': '1' })
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['a.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining('is missing required attribute(s): message')
        );
    });

    test('flags extra attributes', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'A',
                'doc:id': '1',
                message: '"ok"',
                extra: 'nope',
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['a.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining('has extra attribute(s): extra')
        );
    });

    test('flags invalid level', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'TRACE',
                'doc:name': 'A',
                'doc:id': '1',
                message: '"ok"',
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['a.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining('invalid level "TRACE"')
        );
    });

    test('flags empty message: ""', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'A',
                'doc:id': '1',
                message: '""',
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['a.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining('has an empty message')
        );
    });

    test("flags empty message: '' and &quot;&quot; and whitespace", () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({ level: 'INFO', 'doc:name': 'A', 'doc:id': '1', message: "''" }),
            makeLogger({ level: 'INFO', 'doc:name': 'B', 'doc:id': '2', message: '&quot;&quot;' }),
            makeLogger({ level: 'INFO', 'doc:name': 'C', 'doc:id': '3', message: '   \n  ' }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['b.xml']);
        expect(result).toBe(true);
        expect(core.warning.mock.calls.filter(c => /empty message/.test(c[0])).length).toBeGreaterThanOrEqual(3);
    });

    test('flags message that concatenates payload', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        const script =
            `#[
        output application/json ---
        {
          'correlationId': correlationId,
          'payload': "ignored",
          'message': "Start to send message to queue" ++ payload
        }
      ]`;
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'Log',
                'doc:id': '99',
                message: script,
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['c.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining("uses payload data in 'message'")
        );
    });

    test('flags message that interpolates payload inside a quoted string', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        const script =
            `#[
        output application/json ---
        {
          "correlationId": correlationId,
          "payload": "",
          "message": "hello \\(payload)"
        }
      ]`;
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'Log',
                'doc:id': '100',
                message: script,
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['d.xml']);
        expect(result).toBe(true);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining("uses payload data in 'message'")
        );
    });

    test('passes when message is non-empty and does not reference payload', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        const script =
            `#[
        output application/json ---
        {
          "correlationId": correlationId,
          "payload": "",
          "message": "Start to send message to queue"
        }
      ]`;
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'Ok',
                'doc:id': '200',
                message: script,
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['e.xml']);
        expect(result).toBe(false);
        expect(core.warning).not.toHaveBeenCalled();
        expect(core.info).toHaveBeenCalledWith('No issues found with logger message attributes.');
    });

    test('passes when message is a quoted literal that mentions the word payload', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'INFO',
                'doc:name': 'Email',
                'doc:id': '300',
                message: '"Error in sending email. Look at the payload for details"',
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['f.xml']);
        expect(result).toBe(false);
        expect(core.warning).not.toHaveBeenCalled();
        expect(core.info).toHaveBeenCalledWith('No issues found with logger message attributes.');
    });

    test('passes when ERROR level uses the allowed error expression', () => {
        XmlParser.parseXmlFile.mockReturnValue({ any: 'json' });
        const script =
            `#[
        output application/json ---
        {
          'message': error.errorMessage.payload..message[-1] default error.description
        }
      ]`;
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            makeLogger({
                level: 'ERROR',
                'doc:name': 'ExternalError',
                'doc:id': '400',
                message: script,
            }),
        ]);

        const result = LoggerMessageValidator.hasLoggerMessageValidationFailures(['g.xml']);
        expect(result).toBe(false);
        expect(core.warning).not.toHaveBeenCalled();
        expect(core.info).toHaveBeenCalledWith('No issues found with logger message attributes.');
    });
});
