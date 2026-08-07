import * as admin from 'firebase-admin';
import { DocumentPayload, EventContext } from './types';
import { FirestorePathUtil } from './firestore_path_util';

export type FetchMode = 'id' | 'data';

export interface FetchOptions {
  mode?: FetchMode;
  fields?: string[];
}

export function isCollectionPath(resolvedPath: string): boolean {
  const segments = resolvedPath.split('/').filter(Boolean);
  return segments.length % 2 === 1;
}

export async function fetchCollectionData(
  pathTemplate: string,
  data: DocumentPayload,
  context: EventContext,
  options?: FetchOptions
): Promise<any[]> {
  const db = admin.firestore();
  const resolvedPath = FirestorePathUtil.resolvePath(pathTemplate, data, context);
  const mode = options?.mode ?? 'data';
  const isCollection = isCollectionPath(resolvedPath);

  try {
    if (isCollection) {
      const snap = await db.collection(resolvedPath).get();

      if (mode === 'id') return snap.docs.map(doc => doc.id);

      return snap.docs.map(doc => {
        const docData = doc.data();
        if (!options?.fields?.length) return { id: doc.id, ...docData };
        const selectedFields = Object.fromEntries(options.fields.map(f => [f, docData[f]]));
        return { id: doc.id, ...selectedFields };
      });
    } else {
      const docSnap = await db.doc(resolvedPath).get();
      if (!docSnap.exists) return [];

      if (mode === 'id') return [docSnap.id];

      const docData = docSnap.data()!;
      if (!options?.fields?.length) return [{ id: docSnap.id, ...docData }];
      const selectedFields = Object.fromEntries(options.fields.map(f => [f, docData[f]]));
      return [{ id: docSnap.id, ...selectedFields }];
    }
  } catch (err) {
    console.error(`❌ Failed to fetch data from path: ${resolvedPath}`, err);
    return [];
  }
}
