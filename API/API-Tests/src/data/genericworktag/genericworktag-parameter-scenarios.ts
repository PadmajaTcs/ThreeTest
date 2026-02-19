import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST } from '@data/constant-messages';
import * as parameters from '@data/genericworktag/genericworktag-parameters';
import { BaseScenario } from '@interfaces/Scenarios';
import { GenericWorkrtagParameters } from '@interfaces/GenericWorktag';

interface GenericWorkrtagParameterScenarios extends BaseScenario {
  id: string;
  parameters: GenericWorkrtagParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: GenericWorkrtagParameterScenarios[] = [
  {
    name: 'Response has at least 1 record for worktagTypeId="EXPENSE_ITEM"',
    id: '99154',
    parameters: parameters.expenseItemWorktagTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for worktagTypeId="REVENUE_CATEGORY"',
    id: '99155',
    parameters: parameters.revenueCategoryWorktagTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for worktagTypeId="SPEND_CATEGORY"',
    id: '99156',
    parameters: parameters.spendCategoryWorktagTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for worktagTypeId="SALES_ITEM"',
    id: '99157',
    parameters: parameters.salesItemWorktagTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "worktagTypeId" parameter',
    id: '99158',
    parameters: parameters.invalidWorktagTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "worktagTypeName" parameter',
    id: '99159',
    parameters: parameters.invalidWorktagTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "taggableTypeId" parameter',
    id: '99160',
    parameters: parameters.invalidTaggableTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "taggableTypeName" parameter',
    id: '99161',
    parameters: parameters.invalidTaggableTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
];

export const errorParameterScenarios: GenericWorkrtagParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "APIKIT:BAD_REQUEST"',
    id: '99153',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];