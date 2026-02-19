import { INVALID } from '@data/constant-messages';
import { MiscPaymentParameters } from '@interfaces/MiscPayment';

const notSatisfiedWID = '15d1acea2bc81008055c7d8748e60000';
const incorrectlyFormattedWID = 'f7c8f59a6d35102ed36e8fdd12450000';
// TODO: Find valid and fulfilled WID

export const notSatisfiedWIDParameter: MiscPaymentParameters = {
  WID: notSatisfiedWID,
};

export const incorrectlyFormattedWIDParameter: MiscPaymentParameters = {
  WID: incorrectlyFormattedWID,
};

export const invalidWIDParameter: MiscPaymentParameters = {
  WID: INVALID,
};
