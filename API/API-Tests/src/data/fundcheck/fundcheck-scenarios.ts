import { BaseScenario } from '@interfaces/Scenarios';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST } from '../constant-messages';

interface FundCheckParameterScenarios extends BaseScenario {
  id: string;
  parameters: unknown;
  errorType?: string;
}

const INCOMPLETE_FUNDCHECK_PAYLOAD = [
  {
    expenditureType: '518-Travel',
    expenditureOrg: 'HQ/FNM Finance BOS',
    transactionStartDate: '01-OCT-2025',
    transactionEndDate: '01-OCT-2025',
    sourceModule: 'TRL',
    fundsCheck: 'Y',
    encumbrance: 'N',
    reversalFlag: 'N',
    transactionCost: 100.2,
    currencyCode: 'USD',
    awardNum: '76248',
    exchangeRateDate: '01-OCT-2025',
    transactionReference: 'BA05ED8C58921F429B5A017202A83370',
  },
] as const;

export const errorParameterScenarios: FundCheckParameterScenarios[] = [
  {
    name: 'When request body is missing, then returns "BAD_REQUEST"',
    id: '123047',
    parameters: {} as Record<string, never>,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When request body is incomplete, then returns "BAD_REQUEST"',
    id: '123048',
    parameters: INCOMPLETE_FUNDCHECK_PAYLOAD,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];
