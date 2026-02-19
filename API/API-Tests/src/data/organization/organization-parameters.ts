import { OrganizationParameters } from '@interfaces/Organization';
import { INVALID } from '../constant-messages';
import { FORMATED_DATES } from '@data/dates';
import { pageAndPageSizeParameter } from '@data/parameters';

const REGION = 'AFRO';
const COMPANY = 'UNAIDS';
const STAFF_MODEL = 'Position Management';
const ORG_SUBORDINATES = '1266';
const ORG_PATH = 'AF/COM';
const ORG_TYPE = 'Supervisory';
const ORG_NAME = 'Administration';
const IMPLEMENTATION = 'new';
enum Source {
  Full = 'full',
  Change = 'change',
}

export const requiredParameters: OrganizationParameters = {
  ...pageAndPageSizeParameter,
  implementation: IMPLEMENTATION,
};

export const paginationParameter: OrganizationParameters = {
  page: requiredParameters.page,
  pageSize: requiredParameters.pageSize,
};

export const fullSourceParameter: OrganizationParameters = {
  ...requiredParameters,
  source: Source.Full,
};

export const invalidSourceParameter: OrganizationParameters = {
  ...requiredParameters,
  source: INVALID as any,
};

export const validRegionParameter: OrganizationParameters = {
  ...requiredParameters,
  region: REGION
};

export const invalidRegionParameter: OrganizationParameters = {
  ...requiredParameters,
  region: INVALID,
};

export const validCompanyNameParameter: OrganizationParameters = {
  ...requiredParameters,
  companyName: COMPANY,
};

export const invalidCompanyNameParameter: OrganizationParameters = {
  ...requiredParameters,
  companyName: INVALID as any,
};

export const validStaffModelParameter: OrganizationParameters = {
  ...requiredParameters,
  staffModel: STAFF_MODEL,
};

export const invalidStaffModelParameter: OrganizationParameters = {
  ...requiredParameters,
  staffModel: INVALID,
};

// TODO: Check if this parameter filterable
export const validOrgSubordinatesParameter: OrganizationParameters = {
  ...requiredParameters,
  orgSubordinates: ORG_SUBORDINATES,
};

export const invalidOrgSubordinatesParameter: OrganizationParameters = {
  ...requiredParameters,
  orgSubordinates: INVALID,
};

// TODO: Check if this parameter filterable
export const validOrgPathParameter: OrganizationParameters = {
  ...requiredParameters,
  orgPath: ORG_PATH,
};

export const invalidOrgPathParameter: OrganizationParameters = {
  ...requiredParameters,
  orgPath: INVALID,
};

// TODO: Check if this parameter filterable
export const validOrgNameParameter: OrganizationParameters = {
  orgName: ORG_NAME,
};

export const invalidOrgNameParameter: OrganizationParameters = {
  orgName: INVALID,
};

/*
* TODO: Check if this parameter filterable
export const validFalseOrgHierarchyParameter: OrganizationParameters = {
  orgHierarchy: false
};

export const validTrueOrgHierarchyParameter: OrganizationParameters = {
  orgHierarchy: true
};
/** */

export const validOrgTypeParameter: OrganizationParameters = {
  orgType: ORG_TYPE,
};

export const invalidOrgTypeParameter: OrganizationParameters = {
  orgType: INVALID,
};

export const validLastFunctionallyUpdatedParameter: OrganizationParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.juneFirst2024Short
};

export const invalidLastFunctionallyUpdatedParameter: OrganizationParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.nonExistingDate,
};

export const validEffectiveDateParameter: OrganizationParameters = {
  ...requiredParameters,
  effectiveDate: FORMATED_DATES.juneFirst2024Short
};

export const invalidEffectiveDateParameter: OrganizationParameters = {
  ...requiredParameters,
  effectiveDate: FORMATED_DATES.nonExistingDate,
};

export const validFullSourceParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
};

export const invalidSourceParametersSet: OrganizationParameters = {
  ...invalidSourceParameter,
};

export const validRegionParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validRegionParameter,
};

export const invalidRegionParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidRegionParameter,
};

export const validCompanyParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validCompanyNameParameter,
};

export const invalidCompanyParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidCompanyNameParameter,
};

export const validStaffModelParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validStaffModelParameter,
};

export const invalidStaffModelParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidStaffModelParameter,
};

export const validOrgSubordinatesParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validOrgSubordinatesParameter,
};

export const invalidOrgSubordinatesParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidOrgSubordinatesParameter,
};

export const validOrgPathParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validOrgPathParameter,
};

export const invalidOrgPathParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidOrgPathParameter,
};

export const invalidStaffModelAndValidRegionParameters: OrganizationParameters = {
  ...fullSourceParameter,
  ...validRegionParameter,
  ...invalidStaffModelParameter,
};

export const invalidOrgPathAndValidOrgSubordinatesParameters: OrganizationParameters = {
  ...fullSourceParameter,
  ...validOrgSubordinatesParameter,
  ...invalidOrgPathParameter,
};

export const validOrgNameParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validOrgNameParameter,
};

export const invalidOrgNameParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidOrgNameParameter,
};

export const validOrgTypeParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...validOrgTypeParameter,
};

export const invalidOrgTypeParametersSet: OrganizationParameters = {
  ...fullSourceParameter,
  ...invalidOrgTypeParameter,
};

export const validParameters: OrganizationParameters = {
  ...fullSourceParameter,
  ...validRegionParameter,
  ...validStaffModelParameter,
  ...validOrgPathParameter,
};