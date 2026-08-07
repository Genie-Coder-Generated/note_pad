import { NotificationType } from "../../../data/enum/notification_type.enum";
import { NotificationPayloadModel } from "../../../data/models/notification_payload.model";
import { EmailNotificationService } from "../email_notification.service";
import { FcmNotificationService } from "../fcm_notification.service";
import { InAppNotificationService } from "../in_app_notification.service";


export class SendNotification {
    private fcmService = new FcmNotificationService();
    private emailService = new EmailNotificationService();
    private inAppNotificationService = new InAppNotificationService();

    async send(userIds: string[], payload: NotificationPayloadModel): Promise<void> {
        switch (payload.type ?? NotificationType.fcm) {
            case NotificationType.fcm:
                await this.fcmService.sendToUsers(userIds, payload);
                break;

            case NotificationType.email:
                for (const userId of userIds) {
                    await this.emailService.send({ ...payload, targetPath: `/users/${userId}` });
                }
                break;

            case NotificationType.inApp:
                await this.inAppNotificationService.send({ ...payload, targetPath: `/users/${userIds}` })
                break;

            default:
                console.warn(`⚠️ Unknown notification type: ${payload.type}`);
                break;
        }
    }
}
