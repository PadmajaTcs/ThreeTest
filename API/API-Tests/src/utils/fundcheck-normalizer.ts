import type { FundCheck } from '@interfaces/FundCheck';

export type FundCheckApiResponse = Partial<FundCheck> & {
  status?: string;
  packetId?: string | number | null;
};

export const normalizeFundcheck = (apiResponse: FundCheckApiResponse): FundCheck => ({
  packetId: apiResponse.packetId == null ? undefined : String(apiResponse.packetId),
  fundCheckStatus: apiResponse.fundCheckStatus,
  encumbranceStatus: apiResponse.encumbranceStatus,
  errorReason: apiResponse.errorReason,
  lastUpdateDate: apiResponse.lastUpdateDate,
  statusFlag: apiResponse.status ?? apiResponse.statusFlag,
});
