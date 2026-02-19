import { components, paths } from '.temp-typings/types';

export type PaymentTypes = components['schemas']['paymentTypesResponse'];

export type PaymentTypesParameters = paths['/paymenttypes']['get']['parameters']['query'];