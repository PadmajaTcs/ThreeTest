import { BaseScenario } from '@interfaces/Scenarios';
import { OrgHierarchyParameters } from '@interfaces/OrgHierarchy';
import * as parameters from '@data/orghierarchy/orghierarchy-parameters';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST } from '../constant-messages';


interface OrgHierarchyParameterScenarios extends BaseScenario {
  id: string;
  parameters: OrgHierarchyParameters;
  expectedLeastLength?: number;
  expectedOrgTypeId?: string;
  errorType?: string;
}

export const parameterScenarios: OrgHierarchyParameterScenarios[] = [
  {
    name: 'Response with "organizationTypeId"="Workplan_Task" parameter has at least 1 record with "orgTypeId"="Workplan_Task"',
    id: '98503',
    parameters: parameters.workplanTaskOrganizationTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
    expectedOrgTypeId: parameters.workplanTaskOrganizationTypeParameter!.organizationTypeId
  },
  {
    name: 'Response with "organizationTypeId"="Top_Task" parameter has at least 1 record with "orgTypeId"="Top_Task"',
    id: '98504',
    parameters: parameters.topTaskOrganizationTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
    expectedOrgTypeId: parameters.topTaskOrganizationTypeParameter!.organizationTypeId
  },
  {
    name: 'Response with "organizationTypeId"="Supervisory" parameter has at least 1 record with "orgTypeId"="Supervisory"',
    id: '98505',
    parameters: parameters.supervisoryOrganizationTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
    expectedOrgTypeId: parameters.supervisoryOrganizationTypeParameter!.organizationTypeId
  },
  {
    name: 'Response with "organizationTypeId"="Company" parameter has at least 1 record with "orgTypeId"="Company"',
    id: '98506',
    parameters: parameters.companyOrganizationTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
    expectedOrgTypeId: parameters.companyOrganizationTypeParameter!.organizationTypeId
  },
];

export const errorParameterScenarios: OrgHierarchyParameterScenarios[] = [
  {
    name: 'When "organizationTypeId" is invalid, then returns "BAD_REQUEST"',
    id: '98507',
    parameters: parameters.invalidOrganizationTypeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST
  },
];