const core = require("@actions/core");
const path = require("path");
const fs = require("fs").promises;

class AdLinkValidator {
    // REGEX matches key/value pairs where the value is a quoted API XML path.
    // Example matches:
    //   fileName: "/eapi-bms-proxy-hq/.../src/main/.../something.xml"
    //   path: '/papi-foo/.../src/main/...'
    // Captures only the quoted path (group 1).
    //
    // Pattern explained:
    // \b\w+\b        → key (e.g., fileName, path)
    // \s*:\s*        → colon with optional spaces
    // ["']           → opening quote
    // (              → start capture group
    //   [^"']*       → any non-quote chars
    //   (?:eapi-|papi-|sapi-) → must include one of these API prefixes
    //   [^"']*src\/main\/     → must contain 'src/main/'
    //   [^"']+                → at least one more non-quote char (rest of the path)
    // )              → end capture group (the path we want)
    // ["']           → closing quote
    //
    // Flags: g = global (find all), i = case-insensitive
    static REGEX =
        /\b\w+\b\s*:\s*["']([^"']*(?:eapi-|papi-|sapi-)[^"']*src\/main\/[^"']+)["']/gi;

    /**
     * Predicate: returns true if any AD link mismatches are found in XML files.
     * Writes results to CSV.
     * (Behavior identical to previous check().)
     * @param {string[]} xmlFiles
     * @param {object} options
     * @returns {Promise<boolean>} hasFailures
     */
    static async hasAdLinkValidationFailures(xmlFiles, options = {}) {
        const outPath =
            options.outputCsv ||
            process.env.ADLINK_OUTPUT_CSV ||
            path.join(process.cwd(), ".github/actions/output/codecheck-adlink.csv");

        const rows = [];
        let hasFailures = false;

        const candidates = xmlFiles.filter(AdLinkValidator.isApiXmlFile);
        const files = candidates.filter((f) => !AdLinkValidator.isExcludedTargetPath(f));

        core.info(`[ADLINK] Scanning ${files.length} XML files`);
        for (const filePath of files) {
            let content;
            try {
                content = await fs.readFile(filePath, "utf8");
            } catch (err) {
                core.warning(`[ADLINK] Failed to read ${filePath}: ${err.message}`);
                continue;
            }

            const fileLines = content.split(/\r?\n/);
            for (let lineIdx = 0; lineIdx < fileLines.length; lineIdx++) {
                const line = fileLines[lineIdx];

                for (const match of line.matchAll(AdLinkValidator.REGEX)) {
                    const rawFromXml = match[1] || "";
                    const fileNameFromXml = AdLinkValidator.normalizeFileNameFromXml(rawFromXml);
                    const normalizedFile = AdLinkValidator.normalizeDiskPath(filePath);
                    const isMatch = fileNameFromXml === normalizedFile;

                    rows.push({
                        File: filePath,
                        LineNumber: String(lineIdx + 1),
                        FileName: fileNameFromXml,
                        NormalizedFile: normalizedFile,
                        Match: isMatch ? "True" : "False",
                    });

                    if (!isMatch) {
                        hasFailures = true;
                        core.error(
                            `[ADLINK] Mismatch @ ${filePath}:${lineIdx + 1}
  FileName (XML): ${fileNameFromXml}
  Normalized   : ${normalizedFile}`
                        );
                    }
                }
            }
        }

        await AdLinkValidator.writeCsv(outPath, rows);
        core.notice(`[ADLINK] CSV written -> ${outPath}`);
        if (rows.length === 0) {
            core.info("[ADLINK] No occurrences found (no rows).");
        }

        return hasFailures;
    }

    /**
     * TEMP backward-compat wrapper. Prefer hasAdLinkValidationFailures().
     * @deprecated
     */
    static async check(xmlFiles, options = {}) {
        core.notice("AdLinkValidator.check() is deprecated. Use hasAdLinkValidationFailures() instead.");
        return this.hasAdLinkValidationFailures(xmlFiles, options);
    }

    static isApiXmlFile(filePath) {
        const p = AdLinkValidator.toPosix(filePath);
        return p.includes("/API/") && p.endsWith(".xml");
    }

    static isExcludedTargetPath(filePath) {
        return AdLinkValidator.toPosix(filePath).includes("/implementation/target/");
    }

    static toPosix(p) {
        return (p || "").replace(/\\/g, "/");
    }

    static normalizeFileNameFromXml(value) {
        let s = (value || "").trim();
        s = AdLinkValidator.toPosix(s).replace(/\/+/g, "/");
        if (!s.startsWith("/")) s = "/" + s;
        return s;
    }

    static normalizeDiskPath(diskPath) {
        let p = AdLinkValidator.toPosix(diskPath);
        p = p.replace(/.*-API\/src\//, "");
        p = p.replace(/-v3/g, "");
        p = p.replace(/\/+/g, "/").replace(/^\/+/, "");
        return "/" + p;
    }

    static async writeCsv(outPath, rows) {
        await fs.mkdir(path.dirname(outPath), { recursive: true });

        const header = ["File", "LineNumber", "FileName", "NormalizedFile", "Match"];
        const escape = (v) => `"${String(v ?? "").replace(/"/g, '""')}"`;

        const body = rows
            .map((r) => header.map((h) => escape(r[h])).join(","))
            .join("\n");
        const csv = `${header.map(escape).join(",")}\n${body}`;

        await fs.writeFile(outPath, csv, "utf8");
    }
}

module.exports = { AdLinkValidator };
