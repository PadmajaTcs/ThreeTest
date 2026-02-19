import { addDays, addMonths, addYears, format, setHours, startOfYear, subMonths } from 'date-fns';

export const FORMATED_DATES = {
  todayMatcher: format(new Date(), 'yyyy-MM-dd'),
  todayInDateTime: format(new Date(), "yyyy-MM-dd'T'HH:mm:ss'-08:00'"),
  todayNumeric: format(new Date(), 'yyyy-MM-dd-HH:mm'),
  todayPlusOneMonth: format(addMonths(addDays(new Date(), 1), 1), 'yyyy-MM-dd-HH:mm'),
  startOf2023: format(startOfYear(new Date(2023, 0)), 'dd-MMM-yy').toUpperCase(),
  nonExistingDateTime: '2024-02-31-08:00',
  invalidDateTime: '2024-02-31T00:00:00-08:00',
  invalidDateTimeMiliseconds: '2024-02-31T00:00:00.000-08:00',
  startOf2024InDateTime: format((startOfYear(new Date(2024, 0))), "yyyy-MM-dd'T'HH:mm:ss'-08:00'"),
  startOf2023InDateTime: format((startOfYear(new Date(2023, 0))), "yyyy-MM-dd'T'HH:mm:ss'-08:00'"),
  startOf2022Numeric: format(setHours(startOfYear(new Date(2022, 0)), 8), 'yyyy-MM-dd-HH:mm'),
  startOf2024Numeric: format(setHours(startOfYear(new Date(2024, 0)), 8), 'yyyy-MM-dd-HH:mm'),
  startInTwoYearsNumeric: format(setHours(startOfYear(addYears(new Date(), 2)), 8), 'yyyy-MM-dd-HH:mm'),
  startOf2024Short: format(startOfYear(new Date(2024, 0)), 'yyyy-MM-dd'),
  june2023InDateTime: format((new Date(
    2023, 5, 30
  )), "yyyy-MM-dd'T'HH:mm:ss'-08:00'"),
  juneFirst2024Short: '2024-06-01',
  julyFirst2024Short: '2024-07-01',
  junuaryFirst2025Short: '2025-01-30',
  nonExistingDate: '2024-02-31',
  startOf2023Short:'2023-01-01',
  startOf2024June : format(setHours(new Date(
    2024, 5, 1
  ), 8), 'yyyy-MM-dd-HH:mm'),
  twentiethOf2024June  : format(setHours(new Date(
    2024, 5, 20
  ), 8), 'yyyy-MM-dd-HH:mm'),
  startOf2024DecShort : format(setHours(new Date(
    2024, 11, 1
  ), 8), 'yyyy-MM-dd'),
  monthBeforeToday: format(subMonths(addDays(new Date(), 1), 1), "yyyy-MM-dd'T'HH:mm:ss'-08:00'"),
  todayDateTimeMiliseconds: format(new Date(), "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"),
  startOf2023InDateTimeMiliseconds: format((startOfYear(new Date(2023, 0))), "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"),
  effectiveTimestampGsm: '2025-10-08',
};
