import { TravelRequestsData } from '@interfaces/TravelRequests';

export type SortByField = 'startDate' | 'requestId' | 'approvalStatus';
export type OrderBy = 'ascending' | 'descending';

const SORT_EQUAL = 0;

function compareDates(
  a: Date, b: Date, order: OrderBy
): number {
  return order === 'ascending' ? a.getTime() - b.getTime() : b.getTime() - a.getTime();
}

function compareStrings(
  a: string, b: string, order: OrderBy
): number {
  if (a < b) {
    return order === 'ascending' ? -1 : 1;
  }
  if (a > b) {
    return order === 'ascending' ? 1 : -1;
  }
  return SORT_EQUAL;
}

export function checkSorting(
  data: TravelRequestsData,
  field: SortByField = 'startDate',
  order: OrderBy = 'descending'
): boolean | Error {
  if (!data) {
    return new Error('No data');
  }
  for (let i = 1; i < data.length; i++) {
    const prev = data[i - 1][field];
    const curr = data[i][field];

    let comparisonResult: number;
    if (field === 'startDate') {
      comparisonResult = compareDates(
        new Date(prev as string), new Date(curr as string), order
      );
    } else {
      comparisonResult = compareStrings(
        prev as string, curr as string, order
      );
    }

    if (comparisonResult > SORT_EQUAL) {
      return false;
    }
  }
  return true;
}
