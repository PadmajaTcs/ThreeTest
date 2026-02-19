import { INVALID } from '@data/constant-messages';
import { PayeeParameters } from '@interfaces/Payee';

const validMiscellaneousPayeeID = 'MISCELLANEOUS_PAYEE-6-2';

export const validMiscellaneousPayeeIDParameter: PayeeParameters = {
  miscellaneousPayeeID: validMiscellaneousPayeeID,
};

export const invalidMiscellaneousPayeeIDParameter: PayeeParameters = {
  miscellaneousPayeeID: INVALID
};
