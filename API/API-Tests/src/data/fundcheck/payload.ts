import { FundCheckBody } from '@interfaces/FundCheck';
import { uniqueBatchId } from '@utils/uniqueBatchId';

type ItemOverride = Partial<FundCheckBody[number]>;

export const makeFundCheckPayload = (overrides: ItemOverride[] = []): FundCheckBody => {
  const base: Omit<FundCheckBody[number], 'batchId'>[] = [
    {
      expenditureType: '518-Travel',
      expenditureOrg: 'HQ/FNM Finance BOS',
      expenditureItemDate: '01-OCT-2025',
      transactionStartDate: '01-OCT-2025',
      transactionEndDate: '01-OCT-2025',
      sourceModule: 'TRL',
      fundsCheck: 'Y',
      encumbrance: 'N',
      reversalFlag: 'N',
      transactionCost: 100.20,
      currencyCode: 'USD',
      projectNum: 'HQBOS2423817',
      taskNum: '3.1',
      awardNum: '76248',
      exchangeRateDate: '01-OCT-2025',
      transactionReference: 'BA05ED8C58921F429B5A017202A83370',
    },
    {
      expenditureType: '518-Travel',
      expenditureOrg: 'HQ/FNM Finance BOS',
      expenditureItemDate: '01-OCT-2025',
      transactionStartDate: '01-OCT-2025',
      transactionEndDate: '01-OCT-2025',
      sourceModule: 'TRL',
      fundsCheck: 'Y',
      encumbrance: 'N',
      reversalFlag: 'N',
      transactionCost: 101.20,
      currencyCode: 'USD',
      projectNum: 'HQBOS2423817',
      taskNum: '3.1',
      awardNum: '76248',
      exchangeRateDate: '01-OCT-2025',
      transactionReference: 'BA05ED8C58921F429B5A017202A83371',
    },
  ];

  return base.map((item, i) => ({
    ...item,
    ...overrides[i],
    batchId: overrides[i]?.batchId ?? uniqueBatchId(),
  })) satisfies FundCheckBody;
};
