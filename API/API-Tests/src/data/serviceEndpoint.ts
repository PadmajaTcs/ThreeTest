export enum ServiceRequestEndpoint {
  eapiBmsProxy = 'eapi-bms-proxy-hq',
  eapiBmsWd = 'eapi-bms-wd-hq',
  papiBmsCore = 'papi-bms-core',
  papiBmsScheduler = 'papi-bms-scheduler',
  sapiExtsys = 'sapi-extsys',
  sapiGsm = 'sapi-gsm',
  sapiOne = 'sapi-one',
  sapiWorkday = 'sapi-workday',
  sapiSalesforce = 'sapi-salesforce',
  papiSalesforcePlatformevent = 'papi-sfplatformevent',
  papiConnector = 'papi-connector',
  sapiSap = 'sapi-sap',
}

export enum ServiceResponseEndpoint {
  eapiBmsProxy = 'eapi-bms-proxy-hq',
  eapiBmsWd = 'eapi-bms-wd-hq',
  papiBmsCore = 'papi-bms-core-hq',
  papiBmsScheduler = 'papi-bms-scheduler-hq',
  sapiExtsys = 'sapi-extsys-core-hq',
  sapiGsm = 'sapi-gsm-core-hq',
  sapiOne = 'sapi-one-core-hq',
  sapiWorkday = 'sapi-workday-core-hq',
  sapiSalesforce = 'sapi-salesforce-core-hq',
  papiSalesforcePlatformevent = 'papi-salesforceplatformevents-core-hq',
  papiConnector = 'papi-connectors-core-hq',
  sapiSap = 'sapi-sap-core-hq',
}

export const API_SERVICES: string[] = Object.values(ServiceResponseEndpoint);

export enum MockServiceRequestEndpoint {
  eapiBmsProxy = 'eapi-bms-proxy-hq-test',
  eapiBmsWd = 'eapi-bms-wd-hq-test',
  papiBmsCore = 'papi-bms-core-test',
  papiBmsScheduler = 'papi-bms-scheduler-test',
  sapiExtsys = 'sapi-extsys-test',
  sapiGsm = 'sapi-gsm-test',
  sapiOne = 'sapi-one-test',
  sapiWorkday = 'sapi-workday-test',
  sapiSalesforce = 'sapi-salesforce-test',
  papiSalesforcePlatformevent = 'papi-sfplatformevent-test',
  papiConnector = 'papi-connector-test',
  sapiSap = 'sapi-sap-test',
}

export enum MockServiceResponseEndpoint {
  eapiBmsProxy = 'eapi-bms-proxy-hq-test',
  eapiBmsWd = 'eapi-bms-wd-hq-test',
  papiBmsCore = 'papi-bms-core-hq-test',
  papiBmsScheduler = 'papi-bms-scheduler-hq-test',
  sapiExtsys = 'sapi-extsys-core-hq-test',
  sapiGsm = 'sapi-gsm-core-hq-test',
  sapiOne = 'sapi-one-core-hq-test',
  sapiWorkday = 'sapi-workday-core-hq-test',
  sapiSalesforce = 'sapi-salesforce-core-hq-test',
  papiSalesforcePlatformevent = 'papi-salesforceplatformevents-core-hq-test',
  papiConnector = 'papi-connector-hq-test',
  sapiSap = 'sapi-sap-core-hq-test',
}

export const API_SERVICES_MOCK: string[] = Object.values(MockServiceResponseEndpoint);

export const BMS_LOGS_API_SERVICES = [
  'papi-salesforceevents-core',
] as const;