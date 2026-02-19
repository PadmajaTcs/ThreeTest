import { BaseScenario } from '@interfaces/Scenarios';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST } from '../constant-messages';
import { BudgetCheckBody } from '@interfaces/BudgetCheck';
import { INCOMPLETE_BUDGET_CHECK_PAYLOAD } from './payloads';

interface BudgetCheckParameterScenarios extends BaseScenario {
  id: string;
  parameters: BudgetCheckBody;
  errorType?: string;
}

export const errorParameterScenarios: BudgetCheckParameterScenarios[] = [
  {
    name: 'When request body is missing, then returns "BAD_REQUEST"',
    id: '109966',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When reguest body is incomplete, then returns "BAD_REQUEST"',
    id: '109968',
    parameters: INCOMPLETE_BUDGET_CHECK_PAYLOAD,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];