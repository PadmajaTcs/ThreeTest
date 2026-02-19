const fs = require('fs');
const { xml2json } = require('xml-js');

class XmlParser {
  static parseXmlFile(filePath) {
    const xmlData = fs.readFileSync(filePath, 'utf8');
    const result = xml2json(xmlData, {
      compact: true,
      spaces: 4,
      ignoreDeclaration: true,
      ignoreInstruction: true,
      ignoreComment: true,
      ignoreDoctype: true,
    });
    return JSON.parse(result);
  }
}

module.exports = { XmlParser };