import { components, paths } from '.temp-typings/types';

export type Payee = components['schemas']['GenericMiscellaneousPayeeDetailsResponse'];

export type PayeeParameters = paths['/payee']['get']['parameters']['query'];