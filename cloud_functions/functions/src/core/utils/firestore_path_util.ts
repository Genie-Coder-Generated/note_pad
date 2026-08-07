import { DocumentPayload, EventContext } from '../type_def/types';

export abstract class FirestorePathUtil {
  /**
   * Replaces placeholders `{var}` with actual values from data/context.
   */
  static resolvePath(
    target: string,
    data: DocumentPayload,
    context: EventContext
  ): string {
    return target.replace(
      /{(\w+)}/g,
      (_, key) => (data[key] ?? context.params[key] ?? key).toString()
    );
  }

  /**
   * Splits a Firestore path into [collectionPath, documentId].
   * Handles both document and collection paths.
   *
   * - If path is a document path: returns [collectionPath, docId]
   *   → "/users/u1/projects/p1" → ["users/u1/projects", "p1"]
   *
   * - If path is a collection path: returns [collectionPath, null]
   *   → "/users/u1/projects" → ["users/u1/projects", null]
   */
  static splitPath(fullPath: string): [string, string | null] {
    const cleanPath = fullPath.replace(/^\/|\/$/g, '');
    const segments = cleanPath.split('/');

    if (segments.length === 0)
      throw new Error(`Invalid Firestore path: "${fullPath}".`);

    // Odd length → collection path (no docId)
    if (segments.length % 2 === 1) {
      return [segments.join('/'), null];
    }

    // Even length → document path
    const collectionPath = segments.slice(0, -1).join('/');
    const docId = segments[segments.length - 1];
    return [collectionPath, docId];
  }

  /**
   * Returns true if the path represents a collection.
   */
  static isCollectionPath(path: string): boolean {
    const segments = path.replace(/^\/|\/$/g, '').split('/');
    return segments.length % 2 === 1;
  }
}









