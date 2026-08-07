import * as admin from 'firebase-admin';
import { FirestorePathUtil } from '../../utils/firestore_path_util';
import { NotificationPayloadModel } from '../../data/models/notification_payload.model';

/**
 * 📝 SaveNotificationHistory
 * Saves notification history in Firestore.
 */
export class SaveNotificationHistory {
  private db = admin.firestore();

  async saveForUsers(userIds: string[], payload: NotificationPayloadModel): Promise<void> {
    const batch = this.db.batch();

    for (const uid of userIds) {
      const targetPath = payload.targetPath ?? `/users/${uid}/notifications`;
      const [collectionPath] = FirestorePathUtil.splitPath(targetPath);
      const docRef = this.db.collection(collectionPath).doc();

      const historyData = {
        ...payload,
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
      };

      batch.set(docRef, historyData);
    }

    await batch.commit();
    console.log(`📝 Notification history saved for users: ${userIds.join(', ')}`);
  }
}
