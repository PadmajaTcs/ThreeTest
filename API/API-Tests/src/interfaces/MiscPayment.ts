import { components, paths } from '.temp-typings/types';

export type MiscPayment = components['schemas']['miscPaymentResponse'];

export type MiscPaymentParameters = paths['/miscpayment']['get']['parameters']['query'];