import { PaymentTypesParameters } from '@interfaces/PaymentTypes';
import { FORMATED_DATES } from '@data/dates';

export const validCurrentDateParameter: PaymentTypesParameters = {
  currentDate: FORMATED_DATES.todayDateTimeMiliseconds,
};

export const validLastRunDateParameter: PaymentTypesParameters = {
  lastRunDate: FORMATED_DATES.startOf2023InDateTimeMiliseconds,
};

export const invalidLastRunDateAndValidCurrentDateParameters: PaymentTypesParameters = {
  lastRunDate: FORMATED_DATES.invalidDateTimeMiliseconds,
  ...validCurrentDateParameter,
};

export const invalidCurrentDateAndValidLastRunDateParameters: PaymentTypesParameters = {
  currentDate: FORMATED_DATES.invalidDateTimeMiliseconds,
  ...validLastRunDateParameter,
};

export const allValidParameters: PaymentTypesParameters = {
  ...validCurrentDateParameter,
  ...validLastRunDateParameter,
};