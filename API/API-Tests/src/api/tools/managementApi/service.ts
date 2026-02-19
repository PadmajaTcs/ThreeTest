import path from 'path';
import { APIRequestContext } from '@playwright/test';
import { MulesoftPlatformApiClient } from './client'; 
import { DataTransformer } from './dataTransformer'; 
import { FileManager } from './fileManager';

type DataType = 'policies' | 'contracts'; 

const POLICIES = 'policies';
const POLICIES_OUTPUT_DIRECTORY = `.${POLICIES}`;
const POLICIES_OUTPUT_PATH = path.join(POLICIES_OUTPUT_DIRECTORY);
const CONTRACTS = 'contracts';
const CONTRACTS_OUTPUT_DIRECTORY = `.${CONTRACTS}`;
const CONTRACTS_OUTPUT_PATH = path.join(CONTRACTS_OUTPUT_DIRECTORY);

export class MulesoftApiService {
  readonly apiClient: MulesoftPlatformApiClient;

  constructor(readonly request: APIRequestContext) {
    this.apiClient = new MulesoftPlatformApiClient(this.request);
  }

  private getHeaders(type: DataType) {
    switch (type) {
      case 'policies':
        return [
          {id: 'ENV', title: 'ENV'},
          {id: 'APIname', title: 'APIname'},
          {id: 'PolicyAssetId', title: 'PolicyAssetId'},
          {id: 'Endpoint', title: 'Endpoint'}
        ];
      case 'contracts':
        return [
          {id: 'ENV', title: 'ENV'},
          {id: 'APIname', title: 'APIname'},
          {id: 'ContractApp', title: 'ContractApp'},
          {id: 'ContractStatus', title: 'ContractStatus'}
        ];
      default:
        throw new Error(`Unknown type: ${type}`);
    }
  }

  private getOutputDirectory(type: DataType) {
    switch (type) {
      case 'policies':
        return POLICIES_OUTPUT_DIRECTORY;
      case 'contracts':
        return CONTRACTS_OUTPUT_DIRECTORY;
      default:
        throw new Error(`Unknown type: ${type}`);
    }
  }

  private async getMulesoftApiPolicies(environmentId: string, apiId: string) {
    const responseJson = await this.apiClient.fetchApiPolicies(environmentId, apiId);
    return DataTransformer.transformPolicies(responseJson);
  }

  private async fetchItems(
    type: DataType, environmentId: string, serviceApiId: string
  ) {
    let items;
    switch (type) {
      case 'policies':
        items = await this.getMulesoftApiPolicies(environmentId, serviceApiId);
        return items.length === 0 ? [{assetId: null, methodRegex: null, uriTemplateRegex: null}] : items;
      case 'contracts':
        items = await this.apiClient.fetchApiContracts(environmentId, serviceApiId).then(res => res.contracts);
        return items;
      default:
        throw new Error(`Unknown data type: ${type}`);
    }
  }

  private prepareCsvData(
    envName: string, serviceApi: string, items, type: DataType
  ) {
    return items.map(item => {
      if (type === 'policies') {
        return {
          ENV: envName,
          APIname: serviceApi,
          PolicyAssetId: item.assetId,
          Endpoint: item.assetId === null ? 'null' :
            (item.methodRegex === 'All' && item.uriTemplateRegex === 'All' ? 'All' : 
              `${item.methodRegex} ${item.uriTemplateRegex}`)
        };
      } else if (type === 'contracts') {
        return {
          ENV: envName,
          APIname: serviceApi,
          ContractApp: item.application.name,
          ContractStatus: item.status
        };
      }
    });
  }

  async generateCsv(serviceApis: string[], type: DataType) {
    const environments = await this.apiClient.getMulesoftEnvironments();
    const headers = this.getHeaders(type);
    const outputDirectory = this.getOutputDirectory(type);
    let allCsvData = [];
  
    for (const env of environments) {
      for (const serviceApi of serviceApis) {
        const id = await this.apiClient.getMulesoftServiceApiId(env.id, serviceApi);
        const items = await this.fetchItems(
          type, env.id, id
        );
        const csvData = this.prepareCsvData(
          env.name, serviceApi, items, type
        );
        allCsvData = allCsvData.concat(csvData);
      }
    }
    const fileName = `${type}_all_apis.csv`;
    await FileManager.writeToCsv(
      fileName, allCsvData, outputDirectory, headers
    );
  }

  async generateContractsExcel() {
    await FileManager.generateExcelFromCsvFiles(CONTRACTS_OUTPUT_PATH, path.join(CONTRACTS_OUTPUT_PATH, `${CONTRACTS}_tables.xlsx`));
  }

  async generatePoliciesExcel() {
    await FileManager.generateExcelFromCsvFiles(POLICIES_OUTPUT_PATH, path.join(POLICIES_OUTPUT_PATH, `${POLICIES}_tables.xlsx`));
  }
}