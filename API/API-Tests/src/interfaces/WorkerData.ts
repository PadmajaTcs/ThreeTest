import { components, paths } from '.temp-typings/types';

export type WorkerParameters = paths['/workerdata']['get']['parameters']['query'];

export type WorkerResponseWithWorkerDetails = components['schemas']['WorkerWorkerDetails'];

export type WorkerResponseWithWorkers = components['schemas']['WorkerWorkers'];

export type WorkerResponseWithAddresses = components['schemas']['WorkerAddresses'];

export type WorkerResponseWithContracts = components['schemas']['WorkerContracts'];

export type WorkerResponseWithPhones = components['schemas']['WorkerPhones'];

export type WorkerResponseWithPositions = components['schemas']['WorkerPositions'];

export type WorkerResponseWithDependents = components['schemas']['WorkerDependents'];