import { SyncCollectionsHandler } from "../handlers/sync_collections_handler";
import { FetchAndSyncHandler } from "../handlers/fetch_and_sync_handler";
import { FieldCounterHandler } from "../handlers/field_counter_handler";
import { SendNotificationHandler } from "../handlers/send_notification_handler";
import { TriggerHandlerFactory } from "../factories/trigger_handler_factory";


/**
 * Shared TriggerHandlerFactory instance
 * - Can be imported by any Cloud Function
 * - Ensures consistent handlers across triggers
 */
export const triggerFactory = new TriggerHandlerFactory(
  new SyncCollectionsHandler(),
  new FetchAndSyncHandler(),
  new FieldCounterHandler(),
  new SendNotificationHandler()
);
