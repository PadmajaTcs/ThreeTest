const core = require('@actions/core');
const github = require('@actions/github');
const path = require('path');
const fs = require('fs').promises;
const { JsonLoggerValidator } = require('./json-logger-validator/jsonLoggerValidator');
const { AnalysisRunner } = require('./request-validator/analysisRunner');
const { SchedulerValidator } = require('./scheduler-validator/schedulerValidator');
const { CorrelationIdValidator } = require('./correlationId-validator/correlationIdValidator');
const { MuleMessageValidator } = require('./muleMessage-validator/muleMessageValidator');
const { LoggerMessageValidator } = require('./json-logger-validator/loggerMessageValidator');
const { AsDateValidator } = require('./asDateValidator/asDateValidator');
const { HttpStreamingValidator } = require('./httpStreamingValidator/httpStreamingValidator');
const { AdLinkValidator } = require('./adlink-validator/adLinkValidator');
const { UniqueMessageIdValidator } = require('./unique-messageid-validator/uniqueMessageIdValidator');
const { MessageListenerMimeTypeValidator } = require('./azure-service-bus-validator/messageListenerMimeTypeValidator');

async function run() {
  try {
    const token = process.env.GITHUB_TOKEN;
    const context = github.context;
    let xmlFiles = [];

    if (context.payload.pull_request) {
      const changedFiles = await getChangedFiles(token, context);
      xmlFiles = filterXmlFiles(changedFiles);
    } else {
      core.info('No pull request detected. Running in local mode.');
      // Build absolute paths to the API folders relative to this script.
      const localFolders = [
        path.join(__dirname, '../../../API/Experience-API'),
        path.join(__dirname, '../../../API/Process-API'),
        path.join(__dirname, '../../../API/System-API')
      ];
      xmlFiles = await getLocalXmlFiles(localFolders);
    }

    if (xmlFiles.length === 0) {
      core.info('No XML files found for analysis.');
      return
    } else {
      core.info(`XML files for analysis:\n${xmlFiles.join('\n')}`);

      const hasJsonLoggerFailures = JsonLoggerValidator.hasJsonLoggerFailures(xmlFiles);
      if (hasJsonLoggerFailures) core.error('JSON Logger validation failed');

      const hasXmlFailures = await AnalysisRunner.analyse(xmlFiles);
      if (hasXmlFailures) core.error('XML validation failed');

      const hasSchedulerFailures = SchedulerValidator.validate(xmlFiles);
      if (hasSchedulerFailures) core.error('Scheduler validation failed');

      const hasCorrelationIdFailures = CorrelationIdValidator.hasCorrelationIdValidationFailures(xmlFiles);
      if (hasCorrelationIdFailures) core.error('Correlation ID validation failed');

      const hasMuleMessageFailures = MuleMessageValidator.hasMuleMessageValidationFailures(xmlFiles);
      if (hasMuleMessageFailures) core.error('Mule Message validation failed');

      const hasLoggerMessageFailures = LoggerMessageValidator.hasLoggerMessageValidationFailures(xmlFiles);
      if (hasLoggerMessageFailures) core.error('Logger Message validation failed');

      const hasDateValidationFailures = AsDateValidator.hasDateValidationFailures(xmlFiles);
      if (hasDateValidationFailures) core.error('Date validation failed');

      const hasHttpFailures = await HttpStreamingValidator.hasHttpStreamingValidationFailures(xmlFiles);
      if (hasHttpFailures) core.error('HTTP Streaming validation failed');

      const hasAdLinkFailures = await AdLinkValidator.hasAdLinkValidationFailures(xmlFiles);
      if (hasAdLinkFailures) core.error('ADLINK validation failed');

      const hasUniqueMsgIdFailures = await UniqueMessageIdValidator.hasUniqueMessageIdValidationFailures(xmlFiles);
      if (hasUniqueMsgIdFailures) core.error('MessageUniqueId duplication check failed');

      const hasMimeTypeFailures = MessageListenerMimeTypeValidator.hasMessageListenerMimeTypeFailures(xmlFiles);
      if (hasMimeTypeFailures) core.error('Message Listener mime type validation failed');

      if (
        hasJsonLoggerFailures ||
        hasXmlFailures ||
        hasSchedulerFailures ||
        hasCorrelationIdFailures ||
        hasMuleMessageFailures ||
        hasLoggerMessageFailures ||
        hasDateValidationFailures ||
        hasUniqueMsgIdFailures ||
        hasHttpFailures ||
        hasAdLinkFailures ||
        hasMimeTypeFailures
      ) {
        core.setFailed('Code validation failed. Please address the issues above.');
      } else {
        core.info('No issues were found in the XML files.');
      }
    }
  } catch (error) {
    core.setFailed(`Action failed: ${error.message}`);
  }
}

async function getChangedFiles(token, context) {
  const octokit = github.getOctokit(token);
  const { owner, repo } = context.repo;
  const pullNumber = context.payload.pull_request.number;
  const { data } = await octokit.rest.pulls.listFiles({
    owner,
    repo,
    pull_number: pullNumber,
  });

  const allowedStatuses = ['added', 'modified', 'renamed', 'copied', 'changed'];
  const nonDeletedFiles = data.filter((file) => allowedStatuses.includes(file.status));

  return nonDeletedFiles.map((file) => {
    const cleanedPath = file.filename.replace(/^\//, '');
    if (file.filename !== cleanedPath) {
      core.info(`Removed leading slash from ${file.filename}`);
    }
    return cleanedPath;
  });
}

function filterXmlFiles(files) {
  return files.filter((file) => path.extname(file) === '.xml');
}

async function getLocalXmlFiles(folders) {
  let xmlFiles = [];
  for (const folder of folders) {
    core.info(`Scanning folder: ${folder}`);
    const folderFiles = await getFilesRecursively(folder);
    xmlFiles = xmlFiles.concat(folderFiles);
  }
  return xmlFiles.filter((file) => path.extname(file) === '.xml');
}

async function getFilesRecursively(dir) {
  let results = [];
  try {
    const list = await fs.readdir(dir);
    for (const file of list) {
      const filePath = path.join(dir, file);
      core.info(`Checking file: ${filePath}`);
      const fileStat = await fs.stat(filePath);
      if (fileStat.isDirectory()) {
        const recursed = await getFilesRecursively(filePath);
        results = results.concat(recursed);
      } else {
        results.push(filePath);
      }
    }
  } catch (err) {
    core.warning(`Error reading directory ${dir}: ${err.message}`);
  }
  return results;
}

run();
