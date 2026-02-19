import { DutyStationParameters } from '@interfaces/DutyStation';
import { FORMATED_DATES } from '@data/dates';
import { pageAndPageSizeParameter } from '@data/parameters';

export const requiredParameters: DutyStationParameters = {
  implementation: 'new',
  ...pageAndPageSizeParameter,
};

export const validStartDateParameter: DutyStationParameters = {
  ...requiredParameters,
  startDate: FORMATED_DATES.startOf2022Numeric,
};

export const invalidStartDateParameter: DutyStationParameters = {
  startDate: FORMATED_DATES.nonExistingDate,
};

export const validLastFunctionallyUpdatedParameter: DutyStationParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024InDateTime,
};

export const invalidLastFunctionallyUpdatedParameter: DutyStationParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.invalidDateTime,
};