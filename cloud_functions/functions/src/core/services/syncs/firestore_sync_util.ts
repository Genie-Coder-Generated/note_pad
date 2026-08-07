import { FieldMapUtil } from "./field_map_util";
import { FirestorePathUtil } from "./firestore_path_util";
import { isSelfSync } from "./is_self_sync";
import { TriggerEventType, TriggerActionModel } from "../models/firestore_trigger.model";
import { DocumentPayload, EventContext } from "./types";
import * as admin from "firebase-admin";

/**
 * Applies field mapping to data and saves it to a Firestore document.
 */
export async function syncToTargets(
  db: FirebaseFirestore.Firestore,
  action: TriggerActionModel,
  data: DocumentPayload,
  context: EventContext,
  mappedData: Record<string, any>,
  event?: any
) {
  const eventType = action.eventType ?? TriggerEventType.OnDocumentCreated;

  for (const template of action.targetPaths ?? []) {
    const targetPath = FirestorePathUtil.resolvePath(template, data, context);

    if (isSelfSync(targetPath, eventType, event, context)) {
      console.log(`⏭️ Skipped self-sync for ${targetPath}`);
      continue;
    }

    const [collectionPath, docId] = FirestorePathUtil.splitPath(targetPath);
    await db.collection(collectionPath).doc(docId).set(mappedData, { merge: true });

    console.log(`✅ Synced → ${collectionPath}/${docId}`);
  }
}

/**
 * Maps multiple source docs using provided field map.
 */
export function mapSourceDocs(
  docs: { id: string; data: Record<string, any> }[],
  fieldMap?: Record<string, string>
): Record<string, any>[] {
  return docs.map(doc => {
    const mapped = FieldMapUtil.applyMapping(doc.data, fieldMap);
    // Always include source doc ID as "id"
    return { id: doc.id, ...mapped };
  });
}












