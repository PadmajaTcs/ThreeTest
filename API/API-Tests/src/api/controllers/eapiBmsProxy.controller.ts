import { APIRequestContext } from '@playwright/test';
import { BaseController } from './base.controller';
import { BmscheckService } from '@api/services/bmscheckService';
import { FORMATED_DATES } from '@data/dates';
import { TIMEOUTS } from '@data/timeouts';
import { AuthHeaders } from '@interfaces/Headers';
import { QueryParams } from '@interfaces/QueryParams';
import { LeaveEventsParameters } from '@interfaces/LeaveEvents';
import { UnexchangeRatesParameters } from '@interfaces/UnexchangeRates';
import { workerDetailsWorkerTypeParameter } from '@data/workerdata/workerdata-parameters';
import { WorkerParameters } from '@interfaces/WorkerData';
import { OrganizationParameters } from '@interfaces/Organization';
import { LocationsParameters } from '@interfaces/Locations';
import { DutyStationParameters } from '@interfaces/DutyStation';
import { MiscPayeeStatusParameters } from '@interfaces/MiscPayeeStatus';
import { PayeeParameters } from '@interfaces/Payee';
import { MiscPayeeParameters } from '@interfaces/MiscPayee';
import { PaymentTypesParameters } from '@interfaces/PaymentTypes';
import { OrgHierarchyParameters } from '@interfaces/OrgHierarchy';
import { MiscPaymentParameters } from '@interfaces/MiscPayment';
import { TravelRequestsParameters } from '@interfaces/TravelRequests';
import { viewAllParameter } from '@data/travelrequests/travelrequests-parameters';
import { GenericPositionsParameters } from '@interfaces/GenericPositions';
import { validLastUpdatedDateParametersSet } from '@data/leaveevents/leaveevents-parameters';
import { GenericSupplierParameters } from '@interfaces/GenericSupplier';
import { GenericWorkrtagParameters } from '@interfaces/GenericWorktag';
import { FinancialInstitutionsParameters } from '@interfaces/FinancialInstitutions';
import { PayrollInputsParameters } from '@interfaces/Payrollinputs';
import { notSatisfiedWIDParameter } from '@data/miscpayment/miscpayment-parameters';
import { CostCenterAndFundsParameters } from '@interfaces/CostCenterAndFunds';
import { validFullSourceParametersSet } from '@data/organization/organization-parameters';
import { BudgetCheckBody } from '@interfaces/BudgetCheck';
import { expenseItemWorktagTypeIdParameter } from '@data/genericworktag/genericworktag-parameters';
import { businessSiteLocationParameter } from '@data/locations/locations-parameters';
import { validLastFunctionallyUpdatedParameter } from '@data/dutystation/dutystations-parameters';
import { filledStaffingStatusParameter } from '@data/genericpositions/genericpositions-parameters';
import { PerdiemratesParameters } from '@interfaces/Perdiemrates';
import { pageAndPageSizeParameter } from '@data/parameters';
import { FundCheckBody } from '@interfaces/FundCheck';

export class EapiBmsProxyController extends BaseController {
  private bmscheckService: BmscheckService;
  
  constructor(
    requestContext: APIRequestContext, 
    baseUrl: string, 
    private authHeaders: AuthHeaders,
  ) {
    super(
      requestContext, baseUrl, authHeaders
    );
    this.bmscheckService = new BmscheckService(
      requestContext, baseUrl, authHeaders
    );
    this.registerChildController(this.bmscheckService);
  }

  async getOnBmscheck() {
    return await this.bmscheckService.getOnBmscheck();
  }

  async getOnCompensationgrades() {
    return await this.baseClient()
      .method('GET')
      .endpoint('/compensationgrades')
      .send();
  }

  async getOnLeaveEvents(queryParams: LeaveEventsParameters = validLastUpdatedDateParametersSet) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/leaveevents')
      .searchParams(queryParams)
      .send();
  }

  async getOnUnexchangeRates(queryParams: UnexchangeRatesParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/UNexchangerates')
      .searchParams(queryParams)
      .send();
  }

  async getOnWorkerData(queryParams: WorkerParameters = workerDetailsWorkerTypeParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/workerdata')
      .searchParams(queryParams)
      .send();
  }

  async getOnLocations(queryParams: LocationsParameters = businessSiteLocationParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/locations')
      .searchParams(queryParams as QueryParams)
      .send();
  }

  async getOnDutyStation(queryParams: DutyStationParameters = validLastFunctionallyUpdatedParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/dutystation')
      .searchParams(queryParams as QueryParams)
      .send();
  }

  async getOnGenericCountrycc() {
    return await this.baseClient()
      .method('GET')
      .endpoint('/genericcountrycc')
      .send();
  }

  async getOnPayee(queryParams: PayeeParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/payee')
      .searchParams(queryParams)
      .send();
  }

  async getOnMiscPayeeStatus(queryParams: MiscPayeeStatusParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/miscpayeestatus')
      .searchParams(queryParams)
      .send();
  }

  async getOnMiscPayee(queryParams: MiscPayeeParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/miscpayee')
      .searchParams(queryParams)
      .send();
  }

  async getOnPaymentTypes(queryParams: PaymentTypesParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/paymenttypes')
      .searchParams(queryParams)
      .send();
  }

  async getOnOrgHierarchy(queryParams: OrgHierarchyParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/orghierarchy')
      .searchParams(queryParams)
      .send();
  }

  async getOnMiscPayment(queryParams: MiscPaymentParameters = notSatisfiedWIDParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/miscpayment')
      .searchParams(queryParams)
      .send();
  }

  async getOnTravelRequests(queryParams: TravelRequestsParameters = viewAllParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/travelrequests')
      .searchParams(queryParams)
      .send();
  }

  async getOnGenericPositions(queryParams: GenericPositionsParameters = filledStaffingStatusParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/genericpositions')
      .searchParams(queryParams as QueryParams)
      .timeout(TIMEOUTS.TwoMinutes)
      .send();
  }

  async getOnGenericSupplier(queryParams: GenericSupplierParameters = { lastFunctionallyUpdated: FORMATED_DATES.startOf2024InDateTime }) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/genericsupplier')
      .searchParams(queryParams)
      .send();
  }

  async getOnFinancialInstitutions(queryParams: FinancialInstitutionsParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/financialinstitutions')
      .searchParams(queryParams)
      .send();
  }

  async getOnGenericWorktag(queryParams: GenericWorkrtagParameters = expenseItemWorktagTypeIdParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/genericworktag')
      .searchParams(queryParams)
      .send();
  }

  async getOnPayrollInputs(queryParams: PayrollInputsParameters = {}) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/payrollinputs')
      .searchParams(queryParams)
      .send();
  }

  async getOnCostCenterAndFunds(queryParams: CostCenterAndFundsParameters = pageAndPageSizeParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/costcenterandfunds')
      .searchParams(queryParams!)
      .send();
  }

  async getOnOrganization(queryParams: OrganizationParameters = validFullSourceParametersSet) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/organization')
      .searchParams(queryParams as QueryParams)
      .send();
  }

  async postOnBudgetCheck(requestBody: BudgetCheckBody) {
    return await this.baseClient()
      .method('POST')
      .endpoint('/budgetcheck')
      .body(requestBody)
      .send();
  }

  async postOnFundCheck(requestBody: FundCheckBody) {
    return await this.baseClient()
      .method('POST')
      .endpoint('/fundcheck')
      .body(requestBody)
      .send();
  }

  async getOnPerdiemrates(queryParams: PerdiemratesParameters = pageAndPageSizeParameter) {
    return await this.baseClient()
      .method('GET')
      .endpoint('/perdiemrates')
      .searchParams(queryParams as QueryParams)
      .send();
  }
}
