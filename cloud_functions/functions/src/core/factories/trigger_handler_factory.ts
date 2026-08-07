import { TriggerActionType } from '../data/enum/trigger_action_type.enum';
import { FireStoreTriggerModel } from '../data/models/fire_store_trigger_model.model';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { BaseHandler } from '../handlers/base_handler';
import { FetchAndSyncHandler } from '../handlers/fetch_and_sync_handler';
import { FieldCounterHandler } from '../handlers/field_counter_handler';
import { SendNotificationHandler } from '../handlers/send_notification_handler';
import { SyncCollectionsHandler } from '../handlers/sync_collections_handler';
import { DocumentPayload, EventContext } from '../type_def/types';


/**
 * Hybrid TriggerHandlerFactory
 * - Uses dependency-injected handler instances
 * - Maintains internal registry for TriggerActionType -> handler mapping
 */
export class TriggerHandlerFactory {
    private readonly handlerRegistry: Map<TriggerActionType, BaseHandler>;

    constructor(
        syncHandler: SyncCollectionsHandler,
        fetchAndSyncHandler: FetchAndSyncHandler,
        counterHandler: FieldCounterHandler,
        notificationHandler: SendNotificationHandler
    ) {
        // Initialize the registry
        this.handlerRegistry = new Map<TriggerActionType, BaseHandler>([
            [TriggerActionType.sync, syncHandler],
            [TriggerActionType.fetchAndSync, fetchAndSyncHandler],
            [TriggerActionType.fieldCounter, counterHandler],
            [TriggerActionType.sendNotification, notificationHandler],
        ]);
    }

    /**
     * Register or override a handler dynamically at runtime
     */
    public registerHandler(type: TriggerActionType, handler: BaseHandler) {
        if (this.handlerRegistry.has(type)) {
            console.warn("⚠️ Overwriting existing handler for type: ",type);
        }
        this.handlerRegistry.set(type, handler);
    }

    /**
     * Executes an entire trigger model
     */
    public async executeTrigger(
        trigger: FireStoreTriggerModel,
        data: DocumentPayload,
        context: EventContext,
        event?: any
    ): Promise<void> {
        console.log("🚀 Firestore Trigger Started: ", trigger.triggerName);

        for (const action of trigger.actions) {
            await this.executeAction(action, data, context, event);
        }

        console.log("✅ Firestore Trigger Completed: ", trigger.triggerName);
    }

    /**
     * Executes a single action with proper lifecycle hooks
     */
    private async executeAction(
        action: TriggerActionModel,
        data: DocumentPayload,
        context: EventContext,
        event?: any
    ): Promise<void> {
        const handler = this.handlerRegistry.get(action.triggerActionType);

        if (!handler) {
            console.warn("⚠️ No handler registered for action type: ", action.triggerActionType);
            return;
        }

        try {
            // Pre-execution hook
            if (typeof handler.beforeExecute === 'function') {
                await handler.beforeExecute(action, data, context);
            }

            // Main execution
            console.log("▶️ Executing Handler: ", handler.constructor.name);
            await handler.execute(action, data, context, event);

            // Post-execution hook
            if (typeof handler.afterExecute === 'function') {
                await handler.afterExecute(action, data, context);
            }

            console.log("✅ Completed Handler: ", handler.constructor.name);
        } catch (error) {
            console.error(
                `❌ Handler "${handler.constructor.name}" failed for "${action.triggerActionType}":`,
                error
            );
        }
    }
}
