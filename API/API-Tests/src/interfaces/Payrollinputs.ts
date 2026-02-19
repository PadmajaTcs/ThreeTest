import { components, paths } from '.temp-typings/types';

export type PayrollInputResponse = components['schemas']['payrollInputsResponse'];

export type PayrollInputsParameters = paths['/payrollinputs']['get']['parameters']['query'];