const {
    MessageListenerMimeTypeValidator,
} = require("../azure-service-bus-validator/messageListenerMimeTypeValidator");

jest.mock("../utils/xmlParser", () => ({
    XmlParser: { parseXmlFile: jest.fn() },
}));
jest.mock("../utils/jsonDataSearch", () => ({
    JsonDataSearch: { findObjectsByTargetAttribute: jest.fn() },
}));
jest.mock("@actions/core", () => ({
    info: jest.fn(),
    warning: jest.fn(),
    error: jest.fn(),
    notice: jest.fn(),
}));

const { XmlParser } = require("../utils/xmlParser");
const { JsonDataSearch } = require("../utils/jsonDataSearch");
const core = require("@actions/core");

describe("MessageListenerMimeTypeValidator", () => {
    beforeEach(() => {
        jest.clearAllMocks();
    });

    test("returns false (no failures) when there are no listeners", () => {
        XmlParser.parseXmlFile.mockReturnValue({ some: "json" });
        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([]);

        const result =
            MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures([
                "a.xml",
            ]);
        expect(result).toBe(false);
        expect(core.info).toHaveBeenCalledWith(
            "All message-listeners have outputMimeType set."
        );
    });

    test("returns true when a listener is missing outputMimeType", () => {
        XmlParser.parseXmlFile.mockReturnValue({ some: "json" });

        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            { _attributes: { "doc:name": "Listener A" } },
        ]);

        const result =
            MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures([
                "a.xml",
            ]);
        expect(result).toBe(true);
        expect(core.error).toHaveBeenCalledWith(
            expect.stringContaining(
                'a.xml — <azure-service-bus-messaging:message-listener doc:name="Listener A"> is missing required attribute outputMimeType'
            )
        );
    });

    test("returns true when outputMimeType is empty or whitespace", () => {
        XmlParser.parseXmlFile.mockReturnValue({ some: "json" });

        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            { _attributes: { "doc:name": "Empty", outputMimeType: "" } },
            { _attributes: { "doc:name": "Spaces", outputMimeType: "   " } },
        ]);

        const result =
            MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures([
                "b.xml",
            ]);
        expect(result).toBe(true);
        expect(core.error).toHaveBeenCalledTimes(2);
    });

    test("returns false when all listeners have a non-empty outputMimeType", () => {
        XmlParser.parseXmlFile.mockReturnValue({ some: "json" });

        JsonDataSearch.findObjectsByTargetAttribute.mockReturnValue([
            { _attributes: { "doc:name": "L1", outputMimeType: "application/json" } },
            { _attributes: { "doc:name": "L2", outputMimeType: "text/plain" } },
            { _attributes: { "doc:name": "L3", outputMimeType: "application/xml" } },
        ]);

        const result =
            MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures([
                "c.xml",
            ]);
        expect(result).toBe(false);
        expect(core.info).toHaveBeenCalledWith(
            "All message-listeners have outputMimeType set."
        );
        expect(core.error).not.toHaveBeenCalled();
    });

    test("continues on parse error and logs a warning", () => {
        XmlParser.parseXmlFile.mockImplementation(() => {
            throw new Error("bad xml");
        });

        const result =
            MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures([
                "bad.xml",
            ]);
        expect(result).toBe(false);
        expect(core.warning).toHaveBeenCalledWith(
            expect.stringContaining("Failed to parse bad.xml: bad xml")
        );
    });
});
