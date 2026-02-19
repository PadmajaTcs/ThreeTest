import { GenericSupplierParameters } from '@interfaces/GenericSupplier';
import { FORMATED_DATES } from '../dates';
import { INVALID } from '../constant-messages';

const validSupplierGroupId = 'fellowship';
const validCountryId = 'MDG';
const invalidCountryId = 'XYZ';
const validSupplierCategoryId = 'Individual_Supplier';
const validSupplierId = 'SUP-526231';

export const validLastFunctionallyUpdatedParameter: GenericSupplierParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024InDateTime,
};

export const invalidLastFunctionallyUpdatedParameter: GenericSupplierParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.invalidDateTime,
};

export const validSupplierGroupIdParameter: GenericSupplierParameters = {
  supplierGroupId: validSupplierGroupId,
  ...validLastFunctionallyUpdatedParameter,
};

export const invalidSupplierGroupIdParameter: GenericSupplierParameters = {
  supplierGroupId: INVALID,
  ...validLastFunctionallyUpdatedParameter,
};

export const validCountryIdParameter: GenericSupplierParameters = {
  countryId: validCountryId,
  ...validLastFunctionallyUpdatedParameter,
};

export const invalidCountryIdParameter: GenericSupplierParameters = {
  countryId: invalidCountryId,
  ...validLastFunctionallyUpdatedParameter,
};

export const validSupplierCategoryIdParameter: GenericSupplierParameters = {
  supplierCategoryId: validSupplierCategoryId,
  ...validLastFunctionallyUpdatedParameter,
};

export const invalidSupplierCategoryIdParameter: GenericSupplierParameters = {
  supplierCategoryId: INVALID,
  ...validLastFunctionallyUpdatedParameter,
};

export const validSupplierIdParameter: GenericSupplierParameters = {
  supplierId: validSupplierId,
  ...validLastFunctionallyUpdatedParameter,
};

export const invalidSupplierIdParameter: GenericSupplierParameters = {
  supplierId: INVALID,
  ...validLastFunctionallyUpdatedParameter,
};

export const invalidSupplierIdAndValidSupplierGroupIdParameters: GenericSupplierParameters = {
  ...invalidSupplierIdParameter,
  ...validSupplierGroupIdParameter,
};

export const invalidSupplierCategoryIdAndValidCountryIdParameters: GenericSupplierParameters = {
  ...invalidSupplierCategoryIdParameter,
  ...validCountryIdParameter,
};

export const invalidSupplierGroupIdAndValidSupplierCategoryIdParameters: GenericSupplierParameters = {
  ...invalidSupplierGroupIdParameter,
  ...validSupplierCategoryIdParameter,
};

export const invalidCountryIdAndValidSupplierIdParameters: GenericSupplierParameters = {
  ...invalidCountryIdParameter,
  ...validSupplierIdParameter,
};

export const validParameters: GenericSupplierParameters = {
  ...validSupplierGroupIdParameter,
  ...validCountryIdParameter,
  ...validSupplierCategoryIdParameter,
  ...validSupplierIdParameter,
};