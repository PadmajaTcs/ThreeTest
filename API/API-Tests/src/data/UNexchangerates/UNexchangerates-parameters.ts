import { UnexchangeRatesParameters } from '@interfaces/UnexchangeRates';
import { FORMATED_DATES } from '@data/dates';
import { INVALID } from '@data/constant-messages';

export const USD_TO_CHF_INDEX = 27;
enum System {
  Workday = 'workday',
  Gsm = 'gsm'
}
export enum CurrencyRateType {
  Average = 'Average',
  Current = 'Current',
  Closing = 'Closing',
  Hedging = 'Hedging',
}
export enum Currency {
  USD = 'USD',
  EUR = 'EUR',
  BBD = 'BBD',
  SHP = 'SHP',
  XYZ = 'XYZ'
}

export const workdaySystemParameter: UnexchangeRatesParameters = {
  system: System.Workday,
};

export const validWorkdayEffectiveTimestampParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  effectiveTimestamp: FORMATED_DATES.todayInDateTime
};

export const invalidWorkdayEffectiveTimestampParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  effectiveTimestamp: FORMATED_DATES.invalidDateTime
};

export const validWorkdayFromCurrencyParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  fromCurrency: Currency.EUR
};

export const invalidWorkdayFromCurrencyParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  fromCurrency: Currency.XYZ
};

export const validWorkdayToCurrencyParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  toCurrency: Currency.EUR
};

export const invalidWorkdayToCurrencyParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  toCurrency: Currency.XYZ
};

export const invalidWorkdayCurrencyRateTypeParameters: UnexchangeRatesParameters = {
  ...workdaySystemParameter,
  currencyRateType: INVALID as any,
};

export const gsmSystemParameter: UnexchangeRatesParameters = {
  system: System.Gsm,
};

export const validGsmParameters: UnexchangeRatesParameters = {
  ...gsmSystemParameter,
  effectiveTimestamp: FORMATED_DATES.effectiveTimestampGsm,
  fromCurrency: Currency.USD,
  toCurrency: Currency.EUR,
  page: 1,
  pageSize: 100,
};

export const invalidGsmEffectiveTimestampParameters: UnexchangeRatesParameters = {
  ...gsmSystemParameter,
  effectiveTimestamp: FORMATED_DATES.invalidDateTime
};

export const invalidGsmCurrencyRateTypeParameters: UnexchangeRatesParameters = {
  ...gsmSystemParameter,
  currencyRateType: INVALID as any,
};

export const validGsmToCurrencyParameters: UnexchangeRatesParameters = {
  ...gsmSystemParameter,
  toCurrency: Currency.EUR
};