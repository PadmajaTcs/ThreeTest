import { UnexchangeRatesParameters } from '@interfaces/UnexchangeRates';
import * as parameters from '@data/UNexchangerates/UNexchangerates-parameters';
import { HttpStatusCode } from '@data/statusCodes';
import { FORMATED_DATES } from '@data/dates';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import { BaseScenario } from '@interfaces/Scenarios';

interface UnexchangeratesParameterScenarios extends BaseScenario {
  id: string;
  parameters: UnexchangeRatesParameters;
  expectedEffectiveTimestamp?: string;
  expectedFromCurrency?: string;
  expectedToCurrency?: string;
  expectedLeastLength?: number | null;
  expectedCurrencyRateType?: string;
  expectedUnCurrencyCode?: string;
  errorType?: string;
}

export const effectiveTimestampParameterScenarios: UnexchangeratesParameterScenarios[] = [
  {
    name: 'Response should contain correct start-of-year dates per "effectiveTimestamp"',
    id: '98988',
    parameters: parameters.validWorkdayEffectiveTimestampParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedEffectiveTimestamp: FORMATED_DATES.todayInDateTime,
  },
  {
    name: 'Response should contain today dates by default',
    id: '98989',
    parameters: parameters.workdaySystemParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedEffectiveTimestamp: FORMATED_DATES.todayMatcher,
  },
];

export const fromCurrencyParameterScenarios: UnexchangeratesParameterScenarios[] = [
  {
    name: 'Response "from_currency" should match the expected EUR currency',
    id: '98990',
    parameters: parameters.validWorkdayFromCurrencyParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedFromCurrency: parameters.Currency.EUR,
  },
  {
    name: 'Response should contain USD currency by default',
    id: '98991',
    parameters: parameters.workdaySystemParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedFromCurrency: parameters.Currency.USD,
  },
];

export const toCurrencyParameterScenariosWorkday: UnexchangeratesParameterScenarios[] = [
  {
    name: 'Response "to_currency" should match the expected EUR currency',
    id: '98993',
    parameters: parameters.validWorkdayToCurrencyParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedToCurrency: parameters.Currency.EUR,
  }
];

export const toCurrencyParameterScenariosGsm: UnexchangeratesParameterScenarios[] = [
  {
    name: 'Response "to_currency" should match the expected EUR currency',
    id: '121934',
    parameters: parameters.validGsmToCurrencyParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedToCurrency: parameters.Currency.EUR,
  }
];

export const invalidParameterScenariosGsm: UnexchangeratesParameterScenarios[] = [
  {
    name: 'Request should return an error for invalid "effectiveTimestamp"',
    id: '98999',
    parameters: parameters.invalidGsmEffectiveTimestampParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'Request should return an error for invalid "currencyRateType"',
    id: '99000',
    parameters: parameters.invalidGsmCurrencyRateTypeParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];

export const gsmValidationScenarios: UnexchangeratesParameterScenarios[] = [
  {
    name: 'GSM: USD->EUR Request should return UN Rate and expected fields',
    id: '124681',
    parameters: parameters.validGsmParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedFromCurrency: parameters.Currency.USD,
    expectedToCurrency: parameters.Currency.EUR,
    expectedLeastLength: 1,
    expectedUnCurrencyCode: parameters.Currency.EUR,
    expectedCurrencyRateType: 'UN Rate',
  },
];
