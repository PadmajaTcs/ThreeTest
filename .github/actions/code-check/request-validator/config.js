const fs = require('fs');
const path = require('path');

const repoRoot = process.env.GITHUB_WORKSPACE || path.join(__dirname, '../../../../');

const OUTPUT_PATH = path.join(repoRoot, '.github', 'actions', 'output');

if (!fs.existsSync(OUTPUT_PATH)) {
    fs.mkdirSync(OUTPUT_PATH, { recursive: true });
}

const MULE = 'mule';
const HTTP_REQUEST_FILE_NAME = 'http-request-analysis';
const HTTP_REQUEST_CSV_FILE_PATH = `${OUTPUT_PATH}/${HTTP_REQUEST_FILE_NAME}.csv`;
const HTTP_REQUEST_XLSX_FILE_PATH = `${OUTPUT_PATH}/${HTTP_REQUEST_FILE_NAME}.xlsx`;
const HTTP_REQUEST_ATTRIBUTE = 'http:request';
const HTTP_REQUEST_CONFIG_FILE_NAME = 'http-request-config-analysis';
const HTTP_REQUEST_CONFIG_CSV_FILE_PATH = `${OUTPUT_PATH}/${HTTP_REQUEST_CONFIG_FILE_NAME}.csv`;
const HTTP_REQUEST_CONFIG_XLSX_FILE_PATH = `${OUTPUT_PATH}/${HTTP_REQUEST_CONFIG_FILE_NAME}.xlsx`;
const HTTP_REQUEST_CONFIG_ATTRIBUTE = 'http:request-config';
const SFTP_CONFIG_FILE_NAME = 'sftp_config_analysis';
const SFTP_CONFIG_CSV_FILE_PATH = `${OUTPUT_PATH}/${SFTP_CONFIG_FILE_NAME}.csv`;
const SFTP_CONFIG_XLSX_FILE_PATH = `${OUTPUT_PATH}/${SFTP_CONFIG_FILE_NAME}.xlsx`;
const SFTP_CONFIG_ATTRIBUTE = 'sftp:config';
const Scenario = {
    Regular: '1',
    Other: '2',
    BmsCheck: '3',
    Wrapper: '4'
}

module.exports = {
    MULE,
    HTTP_REQUEST_CSV_FILE_PATH,
    HTTP_REQUEST_XLSX_FILE_PATH,
    HTTP_REQUEST_ATTRIBUTE,
    HTTP_REQUEST_CONFIG_CSV_FILE_PATH,
    HTTP_REQUEST_CONFIG_XLSX_FILE_PATH,
    HTTP_REQUEST_CONFIG_ATTRIBUTE,
    SFTP_CONFIG_CSV_FILE_PATH,
    SFTP_CONFIG_XLSX_FILE_PATH,
    SFTP_CONFIG_ATTRIBUTE,
    Scenario
};