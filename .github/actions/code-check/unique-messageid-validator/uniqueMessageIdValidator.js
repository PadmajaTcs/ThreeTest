const core = require("@actions/core");
const path = require("path");
const fs = require("fs").promises;

class UniqueMessageIdValidator {
    /**
     * REGEX explanation:
     * - Matches lines like:  MessageUniqueId: "123e4567-e89b-12d3-a456-426614174000"
     * - Captures ONLY the UUID value (group 1).
     *
     * Pattern:
     *  MessageUniqueId        → literal key
     *  \s*:\s*                → colon with optional spaces
     *  ["']                   → opening quote (single or double)
     *  ( [0-9a-f]{8} - [0-9a-f]{4} - [0-9a-f]{4} - [0-9a-f]{4} - [0-9a-f]{12} )
     *                         → canonical UUID (lowercase hex) captured in group 1
     *  ["']                   → closing quote
     *
     * Flags:
     *  i → case-insensitive (allows upper/lower hex in UUID and key casing if present)
     */
    static REGEX =
        /MessageUniqueId\s*:\s*["']([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})["']/i;

    static toPosix(p) {
        return (p || "").replace(/\\/g, "/");
    }

    static isApiXmlFile(filePath) {
        const p = UniqueMessageIdValidator.toPosix(filePath);
        return p.includes("/API/") && p.endsWith(".xml");
    }

    static isExcludedTargetPath(filePath) {
        return UniqueMessageIdValidator.toPosix(filePath).includes("/implementation/target/");
    }

    /**
     * Predicate: returns true if any duplicate MessageUniqueId values are found.
     * Also writes a CSV of all occurrences (with IsDuplicate column).
     * (Behavior identical to previous check().)
     * @param {string[]} xmlFiles
     * @param {{outputCsv?: string}} options
     * @returns {Promise<boolean>} hasFailures
     */
    static async hasUniqueMessageIdValidationFailures(xmlFiles, options = {}) {
        const outPath =
            options.outputCsv ||
            process.env.UNIQUE_MSGID_OUTPUT_CSV ||
            path.join(process.cwd(), ".github/actions/output/unique-message-id.csv");

        const files = xmlFiles
            .filter(UniqueMessageIdValidator.isApiXmlFile)
            .filter((f) => !UniqueMessageIdValidator.isExcludedTargetPath(f));

        core.info(`[MSGUID] Scanning ${files.length} XML files`);

        const rows = [];
        const occurrences = new Map(); // idLower -> [{ file, line }]
        let hasFailures = false;

        for (const filePath of files) {
            let content;
            try {
                content = await fs.readFile(filePath, "utf8");
            } catch (err) {
                core.warning(`[MSGUID] Failed to read ${filePath}: ${err.message}`);
                continue;
            }

            const lines = content.split(/\r?\n/);
            for (let i = 0; i < lines.length; i++) {
                const line = lines[i];

                const m = line.match(UniqueMessageIdValidator.REGEX);
                if (!m) continue;

                const id = m[1];
                const idLower = id.toLowerCase();

                if (!occurrences.has(idLower)) occurrences.set(idLower, []);
                occurrences.get(idLower).push({ file: filePath, line: i + 1 });

                rows.push({
                    File: filePath,
                    LineNumber: String(i + 1),
                    MessageUniqueId: id,
                    IsDuplicate: "",
                });
            }
        }

        const duplicateIds = new Set(
            [...occurrences.entries()]
                .filter(([_, places]) => places.length > 1)
                .map(([idLower]) => idLower)
        );

        if (duplicateIds.size > 0) {
            hasFailures = true;
            for (const [idLower, places] of occurrences.entries()) {
                if (places.length > 1) {
                    core.error(`[MSGUID] Duplicate MessageUniqueId "${idLower}" found in:`);
                    places.forEach((p) => core.error(`  - ${p.file}:${p.line}`));
                }
            }
        }

        const isDuplicateId = (id) => (duplicateIds.has(id.toLowerCase()) ? "True" : "False");
        rows.forEach((r) => {
            r.IsDuplicate = isDuplicateId(r.MessageUniqueId);
        });

        await UniqueMessageIdValidator.writeCsv(outPath, rows);
        core.notice(`[MSGUID] CSV written -> ${outPath}`);
        if (rows.length === 0) core.info("[MSGUID] No MessageUniqueId occurrences found.");

        return hasFailures;
    }

    static async writeCsv(outPath, rows) {
        await fs.mkdir(path.dirname(outPath), { recursive: true });
        const header = ["File", "LineNumber", "MessageUniqueId", "IsDuplicate"];
        const esc = (v) => `"${String(v ?? "").replace(/"/g, '""')}"`;
        const body = rows.map((r) => header.map((h) => esc(r[h])).join(",")).join("\n");
        const csv = `${header.map(esc).join(",")}\n${body}`;
        await fs.writeFile(outPath, csv, "utf8");
    }
}

module.exports = { UniqueMessageIdValidator };
