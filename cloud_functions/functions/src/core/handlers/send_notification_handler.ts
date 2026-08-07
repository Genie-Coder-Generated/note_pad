import { NotificationType } from '../data/enum/notification_type.enum';
import { TriggerEventType } from '../data/enum/trigger_event_type.enum.ts';
import { NotificationPayloadModel } from '../data/models/notification_payload.model';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { SendNotification } from '../services/notifications/factory/send_notification';
import { SaveNotificationHistory } from '../services/notifications/save_notification_history';
import { FirestoreDataUtil } from '../services/syncs/firestore_data_util.ts';
import { DocumentPayload, EventContext } from '../type_def/types';
import { FirestorePathUtil } from '../utils/firestore_path_util';
import { isSelfSync } from '../utils/is_self_sync';
import { BaseHandler } from './base_handler.ts';



/**
 * 📣 SendNotificationHandler
 * Uses reusable fetchCollectionData to dynamically get user IDs.
 */
export class SendNotificationHandler extends BaseHandler {
    private notifier = new SendNotification();
    private historyService = new SaveNotificationHistory();

    async beforeExecute(action: TriggerActionModel, data: DocumentPayload, context: EventContext) {
        console.log('📣 Preparing SendNotificationHandler...');
    }

    async execute(
        action: TriggerActionModel,
        data: DocumentPayload,
        context: EventContext,
        eventType: TriggerEventType,
        event?: any
    ): Promise<void> {

        let targetUserIds: string[] = [];

        // 1️⃣ Use userIds or userId if provided
        if (Array.isArray(data.userIds)) targetUserIds = data.userIds;
        else if (data.userId) targetUserIds = [data.userId];

        // 2️⃣ Fetch dynamically from provided collection path
        if (!targetUserIds.length && action.fetchPath) {
            targetUserIds = await FirestoreDataUtil.fetchSourceData(action.fetchPath, data, context, { mode: 'id' });
        }

        if (!targetUserIds.length) {
            console.log('⚠️ No target users for notification.');
            return;
        }

        // ✅ Prepare targetPaths & routerPaths
        const targetPaths: string[] = action.targetPaths?.length
            ? action.targetPaths
            : action.notificationPayload?.targetPath
                ? [action.notificationPayload.targetPath]
                : ['/users/{userId}/notifications'];

        const routerPaths: string[] = action.notificationPayload?.routerPaths?.length
            ? action.notificationPayload.routerPaths
            : data.routerPaths?.length
                ? data.routerPaths
                : [action.notificationPayload?.routerPath ?? data.routerPath ?? '/'];

        for (let i = 0; i < targetPaths.length; i++) {
            const targetPathTemplate = targetPaths[i];
            const routerPath = routerPaths[i] ?? routerPaths[0];

            const targetPath = FirestorePathUtil.resolvePath(targetPathTemplate, data, context);

            if (isSelfSync(targetPath, eventType, event, context)) {
                console.log(`⏭️ Skipped self-notification for ${targetPath}`);
                continue;
            }

            const payload: NotificationPayloadModel = {
                title: action?.notificationPayload?.title ?? '',
                ...action.notificationPayload,
                targetPath,
                routerPath,
                type: action.notificationPayload?.type ?? NotificationType.fcm,

            };

            await this.notifier.send(targetUserIds, payload);
            await this.historyService.saveForUsers(targetUserIds, payload);
        }
    }

    async afterExecute() {
        console.log('✅ Completed SendNotificationHandler');
    }
}
