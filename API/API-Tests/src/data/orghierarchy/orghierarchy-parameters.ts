import { INVALID } from '@data/constant-messages';
import { OrgHierarchyParameters } from '@interfaces/OrgHierarchy';

export enum OrganizationTypeId {
  WorkplanTask = 'Workplan_Task',
  TopTask = 'Top_Task',
  CostCenter = 'Cost Center',
  Supervisory = 'Supervisory',
  Company = 'Company',
}

export const defaultPagination: OrgHierarchyParameters = {
  page: '1',
  count: '10'
};

export const workplanTaskOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: OrganizationTypeId.WorkplanTask
};

export const topTaskOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: OrganizationTypeId.TopTask
};

export const costCenterOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: OrganizationTypeId.CostCenter
};

export const supervisoryOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: OrganizationTypeId.Supervisory
};

export const companyOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: OrganizationTypeId.Company
};

export const invalidOrganizationTypeParameter: OrgHierarchyParameters = {
  ...defaultPagination,
  organizationTypeId: INVALID as any
};