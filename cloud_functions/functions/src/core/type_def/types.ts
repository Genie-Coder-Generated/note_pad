export type DocumentPayload = Record<string, any>;

export type EventContext = {
  resource: { name: string };
  params: Record<string, string>;
  eventId?: string;
  timestamp?: string;
  [key: string]: any;
};


export type FieldMap = Record<string, string> | null;