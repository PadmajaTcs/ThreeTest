import { APIRequestContext } from '@playwright/test';
import { ApiConfig } from './apiConfig';
import { AuthHeaders, RequiredHeaders } from '@interfaces/Headers';
import { EapiBmsWdController } from './controllers/eapiBmsWd.controller';
import { EapiBmsProxyController } from './controllers/eapiBmsProxy.controller';
import { OAuthController } from './controllers/oAuth.controller';
import { PapiBmsCoreController } from './controllers/papiBmsCore.controller';
import { PapiBmsSchedulerController } from './controllers/papiBmsScheduler.controller';
import { PapiSalesforcePlatformEventsCoreController } from './controllers/papiSalesforceplatformeventsCore.controller';
import { SapiExtsysCoreController } from './controllers/sapiExtsysCore.controller';
import { SapiGsmCoreController } from './controllers/sapiGsmCore.controller';
import { SapiOneCoreController } from './controllers/sapiOneCore.controller';
import { SapiSalesforceCoreController } from './controllers/sapiSalesforceCore.controller';
import { SapiWorkdayCoreController } from './controllers/sapiWorkdayCore.controller';
import { getValidHeaders } from '@data/headers';
import { PapiConnectorController } from './controllers/papiConnector.controller';
import { SapiSapCoreController } from './controllers/sapiSapCore.controller';

export class ApiClient {
  public readonly apiConfig: ApiConfig;
  readonly oAuth: OAuthController;
  readonly eapiBmsProxy: EapiBmsProxyController;
  readonly eapiBmsWd: EapiBmsWdController;
  readonly papiBmsCore: PapiBmsCoreController;
  readonly papiBmsScheduler: PapiBmsSchedulerController;
  readonly papiSalesforcePlatformEvents: PapiSalesforcePlatformEventsCoreController;
  readonly papiConnector: PapiConnectorController;
  readonly sapiExtsysCore: SapiExtsysCoreController;
  readonly sapiGsmCore: SapiGsmCoreController;
  readonly sapiSapCore: SapiSapCoreController;
  readonly sapiOneCore: SapiOneCoreController;
  readonly sapiSalesforceCore: SapiSalesforceCoreController;
  readonly sapiWorkdayCore: SapiWorkdayCoreController;

  private authHeaders: AuthHeaders;
  private regularHeaders: RequiredHeaders;
  private proxyHeaders: RequiredHeaders;
  private proxyAuthHeaders: AuthHeaders;

  constructor(readonly request: APIRequestContext) {
    this.authHeaders = getValidHeaders({ includeAuth: true });
    this.regularHeaders = getValidHeaders();
    this.proxyHeaders = getValidHeaders({ proxyHeaders: true });
    this.proxyAuthHeaders = getValidHeaders({ proxyHeaders: true, includeProxyAuth: true });

    this.apiConfig = new ApiConfig();
    this.oAuth = new OAuthController(this.request, this.apiConfig.oAuthUrl);
    this.eapiBmsProxy = new EapiBmsProxyController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders,
    );
    this.eapiBmsWd = new EapiBmsWdController(
      this.request, this.apiConfig.bmsWdUrl, this.regularHeaders
    );
    this.papiBmsCore = new PapiBmsCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.papiBmsScheduler = new PapiBmsSchedulerController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.papiSalesforcePlatformEvents = new PapiSalesforcePlatformEventsCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiExtsysCore = new SapiExtsysCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.papiConnector = new PapiConnectorController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiGsmCore = new SapiGsmCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiOneCore = new SapiOneCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiSapCore = new SapiSapCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiSalesforceCore = new SapiSalesforceCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
    this.sapiWorkdayCore = new SapiWorkdayCoreController(
      this.request, this.apiConfig.bmsProxyUrl, this.authHeaders
    );
  }
}
