// import { TriggerActionType } from '../data/enum/trigger_action_type.enum';
// import { FireStoreTriggerModel } from '../data/models/fire_store_trigger_model.model';
// import { TriggerActionModel } from '../data/models/trigger_action.model';
// import { BaseHandler } from '../handlers/base_handler';
// import { FetchAndSyncHandler } from '../handlers/fetch_and_sync_handler';
// import { FieldCounterHandler } from '../handlers/field_counter_handler';
// import { SendNotificationHandler } from '../handlers/send_notification_handler';
// import { SyncCollectionsHandler } from '../handlers/sync_collections_handler';
// import { DocumentPayload, EventContext } from '../type_def/types';
//
// export abstract class TriggerHandlerFactory {
//   private static readonly handlerRegistry: Map<
//     TriggerActionType,
//     new () => BaseHandler
//   > = new Map([
//     [TriggerActionType.sync, SyncCollectionsHandler],
//     [TriggerActionType.fetchAndSync, FetchAndSyncHandler],
//     [TriggerActionType.fieldCounter, FieldCounterHandler],
//     [TriggerActionType.sendNotification, SendNotificationHandler],
//   ]);
//
//   /**
//    * Register a new handler dynamically at runtime.
//    */
//   static registerHandler(
//     type: TriggerActionType,
//     handlerClass: new () => BaseHandler
//   ): void {
//     if (this.handlerRegistry.has(type)) {
//       console.warn(`⚠️ Overwriting existing handler for type: "${type}"`);
//     }
//     this.handlerRegistry.set(type, handlerClass);
//   }
//
//   /**
//    * Executes a full trigger model.
//    * @param event Optional Firestore event object from Cloud Functions.
//    */
//   static async executeTrigger(
//     trigger: FireStoreTriggerModel,
//     data: DocumentPayload,
//     context: EventContext,
//     event?: any
//   ): Promise<void> {
//     console.log("🚀 Firestore Trigger Started: ${trigger.triggerName}");
//
//     for (const action of trigger.actions) {
//       await this.executeAction(action, data, context, event);
//     }
//
//     console.log(`✅ Firestore Trigger Completed: ${trigger.triggerName}`);
//   }
//
//   /**
//    * Executes a single action with before/after lifecycle hooks.
//    */
//   private static async executeAction(
//     action: TriggerActionModel,
//     data: DocumentPayload,
//     context: EventContext,
//     event?: any
//   ): Promise<void> {
//       const HandlerClass = this.handlerRegistry.get(action.triggerActionType);
//
//     if (!HandlerClass) {
//       console.warn(`⚠️ No handler registered for action type: "${action.triggerActionType}"`);
//       return;
//     }
//
//     const handler: BaseHandler = new HandlerClass();
//
//     try {
//       // Pre-execution hook
//       if (typeof handler.beforeExecute === 'function') {
//         await handler.beforeExecute(action, data, context);
//       }
//
//       // Main execution
//       console.log(`▶️ Executing Handler: ${HandlerClass.name}`);
//       await handler.execute(action, data, context, event);
//
//       // Post-execution hook
//       if (typeof handler.afterExecute === 'function') {
//         await handler.afterExecute(action, data, context);
//       }
//
//       console.log(`✅ Completed Handler: ${HandlerClass.name}`);
//     } catch (error) {
//       console.error(
//         `❌ Handler "${HandlerClass.name}" failed for "${action.triggerActionType}":`,
//         error
//       );
//     }
//   }
// }
