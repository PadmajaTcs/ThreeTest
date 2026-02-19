const { XmlParser } = require('./xmlParser');

class JsonDataSearch {
  static searchInJsonFile(filePath, targetAttribute) {
    const jsonData = XmlParser.parseXmlFile(filePath);
    const muleObject = jsonData['mule'];
    return this.findObjectsByTargetAttribute(muleObject, targetAttribute);
  }

  static findObjectsByTargetAttribute(muleObject, targetAttribute) {
    let results = [];
    if (muleObject !== null && typeof muleObject === 'object') {
      if (targetAttribute in muleObject) {
        results.push(muleObject[targetAttribute]);
      }
      Object.values(muleObject).forEach(value => {
        results = results.concat(this.findObjectsByTargetAttribute(value, targetAttribute));
      });
    } else if (Array.isArray(muleObject)) {
      muleObject.forEach(item => {
        results = results.concat(this.findObjectsByTargetAttribute(item, targetAttribute));
      });
    }

    return results;
  }
}

module.exports = { JsonDataSearch };