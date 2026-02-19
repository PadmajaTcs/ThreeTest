const core = require('@actions/core');
const fs = require('fs').promises;
const { XMLParser } = require('fast-xml-parser');

class HttpStreamingValidator {
    /**
     * Returns true if any file violates HTTP streaming rules.
     * Applies request-only semantics for streaming vs outputMimeType.
     * For configs, only invalid streaming values fail.
     * @param {string[]} xmlFiles
     * @returns {Promise<boolean>} hasFailures
     */
    static async hasHttpStreamingValidationFailures(xmlFiles) {
        let hasFailures = false;

        for (const file of xmlFiles) {
            try {
                const xmlContent = await fs.readFile(file, 'utf8');
                const parser = new XMLParser({ ignoreAttributes: false, attributeNamePrefix: '' });
                const parsedXml = parser.parse(xmlContent);

                if (!parsedXml['mule']) {
                    core.info(`Skipping ${file}: No <mule> root element found.`);
                    continue;
                }

                const httpConfigs = parsedXml['mule']['http:request-config'] || [];
                const httpConfigsArray = Array.isArray(httpConfigs) ? httpConfigs : [httpConfigs].filter(Boolean);

                const httpRequests = parsedXml['mule']['http:request'] || [];
                const httpRequestsArray = Array.isArray(httpRequests) ? httpRequests : [httpRequests].filter(Boolean);

                if (httpConfigsArray.length === 0 && httpRequestsArray.length === 0) {
                    core.info(`No <http:request-config> or <http:request> elements found in ${file}.`);
                    continue;
                }

                for (const config of httpConfigsArray) {
                    if (Object.prototype.hasOwnProperty.call(config, 'streaming')) {
                        const streamingValue = String(config.streaming);
                        if (!['true', 'false'].includes(streamingValue)) {
                            core.error(
                                `Invalid streaming value in ${file} for <http:request-config>: "${streamingValue}". Allowed: "true" or "false"`
                            );
                            hasFailures = true;
                        }
                    }
                }

                for (const request of httpRequestsArray) {
                    const hasStreaming = Object.prototype.hasOwnProperty.call(request, 'streaming');
                    const streamingValue = hasStreaming ? String(request.streaming) : null;
                    const hasOutputMime =
                        Object.prototype.hasOwnProperty.call(request, 'outputMimeType') &&
                        String(request.outputMimeType).trim() !== '';

                    if (!hasStreaming) continue;

                    if (!['true', 'false'].includes(streamingValue)) {
                        core.error(
                            `Invalid streaming value in ${file} for <http:request>: "${streamingValue}". Allowed: "true" or "false"`
                        );
                        hasFailures = true;
                        continue;
                    }

                    if (streamingValue === 'true') {
                        if (!hasOutputMime) {
                            core.error(
                                `HTTP request in ${file} has streaming="true" but no outputMimeType set`
                            );
                            hasFailures = true;
                        }
                    } else {
                        core.error(
                            `HTTP request in ${file} has streaming="false" which is not allowed`
                        );
                        hasFailures = true;
                    }
                }
            } catch (error) {
                core.error(`Error processing ${file} for HTTP validation: ${error.message}`);
                hasFailures = true;
            }
        }

        return hasFailures;
    }

    /**
     * @deprecated
     */
    static async check(xmlFiles) {
        core.notice('HttpStreamingValidator.check() is deprecated. Use hasHttpStreamingValidationFailures() instead.');
        return this.hasHttpStreamingValidationFailures(xmlFiles);
    }

    /**
     * Predicate: returns true if "streaming" is enabled on an item.
     * Kept for API compatibility (used elsewhere).
     * @param {object} item
     * @returns {boolean}
     */
    static isStreamingEnabledOnItem(item) {
        if (!('streaming' in item._attributes)) {
            return true;
        }
        return item._attributes.streaming === 'true';
    }

    /**
     * @deprecated
     */
    static checkItem(item) {
        core.notice('HttpStreamingValidator.checkItem() is deprecated. Use isStreamingEnabledOnItem() instead.');
        return this.isStreamingEnabledOnItem(item);
    }
}

module.exports = { HttpStreamingValidator };
