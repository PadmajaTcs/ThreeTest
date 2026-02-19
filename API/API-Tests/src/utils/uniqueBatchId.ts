const PREFIX = 'WD_INTEGRATION_EVENT-6-';

export const uniqueBatchId = (): string => {
  const ts = Date.now().toString(36).toUpperCase();
  const rnd = Math.floor(Math.random() * Math.pow(36, 4))
    .toString(36)
    .padStart(4, '0')
    .toUpperCase();
  return `${PREFIX}${ts}${rnd}`;
};
