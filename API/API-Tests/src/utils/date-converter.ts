import { parseISO } from 'date-fns';

export function convertToISODate(dateString: string | null): Date | null {
  if (!dateString) {
    return null;
  }

  if (/^\d{4}-\d{2}-\d{2}$/.test(dateString)) {
    return parseISO(`${dateString}T00:00:00`);
  }

  const offsetMatch = /^(\d{4}-\d{2}-\d{2})(-\d{2}:\d{2})$/.exec(dateString);
  if (offsetMatch) {
    const [ , ymd, offset ] = offsetMatch;
    return parseISO(`${ymd}T00:00:00${offset}`);
  }

  return parseISO(dateString);
}
