import { components, paths } from '.temp-typings/types';

export type Organizations = components['schemas']['organizationDailyResponse'];

export type OrganizationParameters = paths['/organization']['get']['parameters']['query'];