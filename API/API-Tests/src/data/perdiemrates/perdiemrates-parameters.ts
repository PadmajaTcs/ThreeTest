import { INVALID } from '@data/constant-messages';
import { FORMATED_DATES } from '@data/dates';
import { pageAndPageSizeParameter } from '@data/parameters';
import { PerdiemratesParameters } from '@interfaces/Perdiemrates';

const countryCode = 'FRA';

export const validDateParameter: PerdiemratesParameters = {
  ...pageAndPageSizeParameter,
  date: FORMATED_DATES.todayMatcher,
};

export const validCountryCodeParameter: PerdiemratesParameters = {
  ...pageAndPageSizeParameter,
  countryCode: countryCode,
};

export const allValidParameters: PerdiemratesParameters = {
  ...validDateParameter,
  ...validCountryCodeParameter,
};

export const invalidDateParameter: PerdiemratesParameters = {
  ...pageAndPageSizeParameter,
  date: FORMATED_DATES.nonExistingDateTime,
};

export const invalidCountryCodeParameter: PerdiemratesParameters = {
  ...pageAndPageSizeParameter,
  countryCode: INVALID,
};

export const invalidDateAndValidCountryCodeParameters: PerdiemratesParameters = {
  ...invalidDateParameter,
  ...validCountryCodeParameter,
};

export const invalidCountryCodeAndValidDateParameters: PerdiemratesParameters = {
  ...validDateParameter,
  ...invalidCountryCodeParameter,
};