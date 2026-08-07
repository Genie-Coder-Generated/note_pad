import { TriggerEventType } from '../data/enum/trigger_event_type.enum';
import { EventContext } from '../type_def/types';
import { getEventRefPath } from './get_event_ref_path';

/**
 * 🔹 Utility: Checks whether a target path equals the originating document path.
 * Prevents infinite sync loops during Firestore cross-collection syncs.
 */
export function isSelfSync(
  targetPath: string,
  eventType: TriggerEventType,
  event: any,
  context: EventContext
): boolean {
  const originPath = getEventRefPath(eventType, event, context);

  // Normalize paths for consistency between v1/v2 or full URIs
  const normalize = (path: string) =>
    path.toLowerCase().replace(/^projects\/[^/]+\/databases\/\(default\)\/documents\//, '');

  return normalize(targetPath) === normalize(originPath);
}
















