import { EventContext } from './types';
import { TriggerEventType } from '../models/firestore_trigger.model';

/**
 * 🔹 getEventRefPath
 * Safely extracts the Firestore document reference path for Firestore v2 functions.
 *
 * Supports v2 handler formats:
 * - event.data.after / event.data.before / event.data.ref
 * - context.resource.name fallback (for v1-style or fully-qualified URIs)
 */
export function getEventRefPath(
  eventType: TriggerEventType,
  event: Record<string, any>,
  context: EventContext
): string {
  // Defensive extraction of snapshot refs for each event type
  const refPathMap: Record<TriggerEventType, string | undefined> = {
    [TriggerEventType.OnDocumentCreated]: event?.data?.ref?.path,
    [TriggerEventType.OnDocumentDeleted]: event?.data?.ref?.path,
    [TriggerEventType.OnDocumentUpdated]: event?.data?.after?.ref?.path,
    [TriggerEventType.OnDocumentWritten]:
      event?.data?.after?.ref?.path ?? event?.data?.ref?.path,
  };

  // Fallback to Firestore v1-style full resource name if ref path missing
  const path = refPathMap[eventType] ?? context?.resource?.name ?? '';

  // Clean up full URI → return only Firestore document path if necessary
  // Example: "projects/{project}/databases/(default)/documents/users/userId"
  const firestorePrefix = '/documents/';
  if (path.includes(firestorePrefix)) {
    return path.substring(path.indexOf(firestorePrefix) + firestorePrefix.length);
  }

  return path;
}







