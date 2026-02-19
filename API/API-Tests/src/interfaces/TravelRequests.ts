import { components, paths } from '.temp-typings/types';

export type TravelRequests = components['schemas']['travelRequestsResponse'];

export type TravelRequestsData = components['schemas']['travelRequestsResponse']['data'];

export type TravelRequestsParameters = paths['/travelrequests']['get']['parameters']['query'];