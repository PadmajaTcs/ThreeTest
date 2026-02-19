import { FORMATED_DATES } from '@data/dates';
import { FinancialInstitutionsParameters } from '@interfaces/FinancialInstitutions';

export const validAsOfEffectiveDateParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.todayMatcher,
};

export const validAsOfEntryDateTimeParameter: FinancialInstitutionsParameters = {
  asOfEntryDateTime: FORMATED_DATES.todayMatcher,
};

export const invalidAsOfEffectiveDateParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.nonExistingDate,
};

export const invalidAsOfEntryDateTimeParameter: FinancialInstitutionsParameters = {
  asOfEntryDateTime: FORMATED_DATES.nonExistingDate,
};

export const validAsOfEntryDateTimeAsOfEffectiveDateAndParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.todayMatcher,
  asOfEntryDateTime: FORMATED_DATES.todayMatcher,
};

export const invalidAsOfEffectiveDateAndValidAsOfEntryDateTimeParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.nonExistingDate,
  asOfEntryDateTime: FORMATED_DATES.todayMatcher,
};

export const invalidAsOfEntryDateTimeAndValidAsOfEffectiveDateParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.todayMatcher,
  asOfEntryDateTime: FORMATED_DATES.nonExistingDate,
};

export const invalidAsOfEntryDateTimeAndAsOfEffectiveDateParameter: FinancialInstitutionsParameters = {
  asOfEffectiveDate: FORMATED_DATES.nonExistingDate,
  asOfEntryDateTime: FORMATED_DATES.nonExistingDate,
};