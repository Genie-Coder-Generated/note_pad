import * as admin from 'firebase-admin';
import { FieldMapUtil } from '../../utils/field_map_util';
import { DocumentPayload, EventContext } from '../../type_def/types';
import { FirestorePathUtil } from '../../utils/firestore_path_util';



export interface FetchOptions {
  mode?: 'id' | 'data';
  fields?: string[];
}


export class FirestoreDataUtil {


  // 🔹 Fetch source data (collection or document)
   /**
   * 🔹 Fetch Firestore data from either collection or document path.
   * Supports returning only IDs or full data (with optional field selection).
   */
  static async fetchSourceData(
    sourcePathTemplate: string,
    data: DocumentPayload,
    context: EventContext,
    options?: FetchOptions
  ): Promise<any[]> {
    const db = admin.firestore();
    const resolvedPath = FirestorePathUtil.resolvePath(sourcePathTemplate, data, context);
    const isCollection = FirestorePathUtil.isCollectionPath(resolvedPath);

    const mode = options?.mode ?? 'data';

    if (isCollection) {
      const snap = await db.collection(resolvedPath).get();

      // ⚙️ mode: 'id' → return just the doc IDs
      if (mode === 'id') {
        return snap.docs.map(doc => doc.id);
      }

      // ⚙️ mode: 'data' → return data (all or selected fields)
      return snap.docs.map(doc => {
        const docData = doc.data();
        if (options?.fields?.length) {
          const selected = Object.fromEntries(
            options.fields.map(f => [f, docData[f]])
          );
          return { id: doc.id, ...selected };
        }
        return { id: doc.id, ...docData };
      });
    }

    // 🔸 Handle single document
    const docSnap = await db.doc(resolvedPath).get();
    if (!docSnap.exists) return [];

    if (mode === 'id') {
      return [docSnap.id];
    }

    const docData = docSnap.data() ?? {};
    if (options?.fields?.length) {
      const selected = Object.fromEntries(
        options.fields.map(f => [f, docData[f]])
      );
      return [{ id: docSnap.id, ...selected }];
    }

    return [{ id: docSnap.id, ...docData }];
  }

  // 🔹 Map sourceFields for multiple docs (mapping happens once)
  static mapDocs(
    docs: { id: string; data: Record<string, any> }[],
    fieldMap?: Record<string, string>
  ): { id: string; data: Record<string, any> }[] {
    return docs.map(doc => ({ id: doc.id, data: FieldMapUtil.applyMapping(doc.data, fieldMap) }));
  }

  /**
   * 🔹 Sync multiple docs to Firestore target path.
   * Supports both collection and document paths.
   *
   * If `targetPath` ends with a document → save all data under that document.
   * If `targetPath` is a collection → save each doc using its own ID.
   */
  static async syncToTarget(
    targetPathTemplate: string,
    docs: { id: string; data: Record<string, any> }[],
    data: DocumentPayload,
    context: EventContext
  ) {
    const db = admin.firestore();
    const targetPath = FirestorePathUtil.resolvePath(targetPathTemplate, data, context);
    const [collectionPath, docId] = FirestorePathUtil.splitPath(targetPath);

    for (const item of docs) {
      const id = docId ?? item.id; // ✅ unified id logic
      await db.collection(collectionPath).doc(id).set(item.data, { merge: true });
      console.log(`✅ Synced doc → ${collectionPath}/${id}`);
    }
  }
}

















