export interface BaseMetadata {
  records: number | null;
  tenant?: string;
  duration: string;
}

export interface WorkerMetadata extends Omit<BaseMetadata, 'tenant'> {
  totalRecords: number;
  page: number;
  pageSize: number;
  totalPages: number;
  asOf: string;
  workerData: string;
  templateversion: string;
  templatename: string;
  datatype: string;
  duration_masking: string;
}

export interface MetadataWithOperations extends BaseMetadata {
  operations: Operation[];
}

export interface Operation {
  rel: string;
  href: string;
}