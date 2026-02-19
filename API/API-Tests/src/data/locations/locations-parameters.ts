import { LocationsParameters } from '@interfaces/Locations';
import { INVALID } from '@data/constant-messages';
import { pageAndPageSizeParameter } from '@data/parameters';

export enum LocationUsage {
  TrainingRoom = 'Training Room', // XXX: null records
  ExtendedEnterpriseAffiliation = 'Extended Enterprise Affiliation', // XXX: null records
  shipTo = 'Ship-To',
  Housing = 'Housing', // XXX: null records
  OffSiteRecruiting = 'Off-Site Recruiting', // XXX: null records
  JobPosting = 'Job Posting',
  PayrollTax = 'Payroll Tax', // XXX: null records
  Par = 'Par', // XXX: null records
  Instructional = 'Instructional', // XXX: null records
  Campus = 'Campus', // XXX: null records
  Inventory = 'Inventory', // XXX: null records
  WorkSpace = 'Work Space', // XXX: null records
  BusinessAsset = 'Business Asset',
  BusinessSite = 'Business Site',
}

export const requiredParameters: LocationsParameters = {
  implementation: 'new',
  ...pageAndPageSizeParameter,
};

export const trainingRoomLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.TrainingRoom],
};

export const extendedEnterpriseAffiliationLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.ExtendedEnterpriseAffiliation],
};

export const shipToLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.shipTo],
};

export const housingLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.Housing],
};

export const offSiteRecruitingLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.OffSiteRecruiting],
};

export const jobPostingLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.JobPosting],
};

export const payrollTaxLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.PayrollTax],
};

export const parLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.Par],
};

export const instructionalLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.Instructional],
};

export const campusLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.Campus],
};

export const inventoryLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.Inventory],
};

export const workSpaceLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.WorkSpace],
};

export const businessAssetLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.BusinessAsset],
};

export const businessSiteLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: [LocationUsage.BusinessSite],
};

export const invalidLocationParameter: LocationsParameters = {
  ...requiredParameters,
  locationUsage: INVALID as any,
};