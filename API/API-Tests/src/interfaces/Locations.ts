import { components, paths } from '.temp-typings/types';

export type Locations = components['schemas']['LocationsResponse'];

export type LocationsParameters = paths['/locations']['get']['parameters']['query'];