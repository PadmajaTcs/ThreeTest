const core = require('@actions/core');
const { XmlParser } = require('../utils/xmlParser');
const { JsonDataSearch } = require('../utils/jsonDataSearch');

class MessageListenerMimeTypeValidator {
    static validateSingleListener(node, filePath) {
        if (!node || typeof node !== 'object') return false;

        const attrs = node._attributes || {};
        const missing =
            !('outputMimeType' in attrs) || String(attrs.outputMimeType).trim() === '';

        if (missing) {
            const name = attrs['doc:name'] || '(unnamed)';
            core.error(
                `${filePath} — <azure-service-bus-messaging:message-listener doc:name="${name}"> is missing required attribute outputMimeType`
            );
        }

        return missing;
    }

    static hasMessageListenerMimeTypeFailures(xmlFiles) {
        let hasFailures = false;

        for (const filePath of xmlFiles) {
            let json;
            try {
                json = XmlParser.parseXmlFile(filePath);
            } catch (e) {
                core.warning(`Failed to parse ${filePath}: ${e.message}`);
                continue;
            }

            const listeners = JsonDataSearch.findObjectsByTargetAttribute(
                json,
                'azure-service-bus-messaging:message-listener'
            );

            const allListeners = Array.isArray(listeners)
                ? listeners.flat()
                : listeners
                    ? [listeners]
                    : [];

            for (const node of allListeners) {
                if (MessageListenerMimeTypeValidator.validateSingleListener(node, filePath)) {
                    hasFailures = true;
                }
            }
        }

        if (!hasFailures) {
            core.info('All message-listeners have outputMimeType set.');
        }
        return hasFailures;
    }
}

module.exports = { MessageListenerMimeTypeValidator };
