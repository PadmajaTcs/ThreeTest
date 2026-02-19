import { INVALID } from '@data/constant-messages';
import { MiscPayeeParameters } from '@interfaces/MiscPayee';
import { FORMATED_DATES } from '../dates';

const validMiscellaneousPayeeID = 'MISCELLANEOUS_PAYEE-6-2';

export enum MiscellaneousPayeeCategoryID {
  ResearchParticipant = 'Research_Participant',
  GuestSpeaker = 'Guest_Speaker',
}

export enum CountryCode {
  USA = 'USA',
  XYZ = 'XYZ'
}

export const validLastFunctionallyUpdatedParameter: MiscPayeeParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024InDateTime,
};

export const invalidLastFunctionallyUpdatedParameter: MiscPayeeParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.invalidDateTime,
};

export const validMiscellaneousPayeeIDParameter: MiscPayeeParameters = {
  miscellaneousPayeeID: validMiscellaneousPayeeID,
};

export const invalidMiscellaneousPayeeIDParameter: MiscPayeeParameters = {
  miscellaneousPayeeID: INVALID
};

export const validResearchParticipantCategoryParameter: MiscPayeeParameters = {
  miscellaneousPayeeCategoryID: MiscellaneousPayeeCategoryID.ResearchParticipant,
};

export const validGuestSpeakerCategoryParameter: MiscPayeeParameters = {
  miscellaneousPayeeCategoryID: MiscellaneousPayeeCategoryID.GuestSpeaker,
};

export const invalidMiscellaneousPayeeCategoryIDParameter: MiscPayeeParameters = {
  miscellaneousPayeeCategoryID: INVALID,
};

export const validCountryCodeParameter: MiscPayeeParameters = {
  countryCode: CountryCode.USA,
};

export const invalidCountryCodeParameter: MiscPayeeParameters = {
  countryCode: CountryCode.XYZ,
};

export const invalidMiscellaneousPayeeCategoryIDAndValidCountryCodeParameters: MiscPayeeParameters = {
  ...invalidMiscellaneousPayeeCategoryIDParameter,
  ...validCountryCodeParameter,
};

export const invalidCountryCodeAndValidMiscellaneousPayeeCategoryIDParameters: MiscPayeeParameters = {
  ...validResearchParticipantCategoryParameter,
  ...invalidCountryCodeParameter,
};


export const allValidParameters: MiscPayeeParameters = {
  ...validLastFunctionallyUpdatedParameter,
  ...validMiscellaneousPayeeIDParameter,
  ...validResearchParticipantCategoryParameter,
  ...validCountryCodeParameter,
};