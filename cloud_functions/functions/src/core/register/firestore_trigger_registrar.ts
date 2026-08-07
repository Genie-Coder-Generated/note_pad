// import * as functions from 'firebase-functions/v2';
// import { TriggerEventType } from '../data/enum/trigger_event_type.enum';
// import { DocumentPayload, EventContext } from '../type_def/types';
// import { FireStoreTriggerModel } from '../data/models/fire_store_trigger_model.model';
// import { TriggerHandlerFactory } from '../factories/firestore_trigger_factory';
//
//
// export class FirestoreTriggerRegistrar {
//   static registerTriggers(triggers: FireStoreTriggerModel[]): Record<string, any> {
//     const exportsMap: Record<string, any> = {};
//     for (const trigger of triggers) {
//       const triggerFn = this.createTriggerFunction(trigger);
//       exportsMap[trigger.triggerName] = triggerFn;
//     }
//     return exportsMap;
//   }
//
//   private static createTriggerFunction(trigger: FireStoreTriggerModel) {
//     const docRef = functions.firestore.document(trigger.documentPath);
//     switch (trigger.eventType) {
//       case TriggerEventType.onDocumentCreated:
//         return docRef.onCreate(async (event) => this.execute(event, trigger));
//       case TriggerEventType.onDocumentUpdated:
//         return docRef.onUpdate(async (event) => this.execute(event, trigger));
//       case TriggerEventType.onDocumentDeleted:
//         return docRef.onDelete(async (event) => this.execute(event, trigger));
//
//       case TriggerEventType.onDocumentWritten:
//         return docRef.onWrite(async (event) => this.execute(event, trigger));
//       default:
//         throw new Error(`Unsupported Firestore event type: ${trigger.eventType}`);
//     }
//   }
//
//   private static async execute(event: any, trigger: FireStoreTriggerModel): Promise<void> {
//     try {
//       const data: DocumentPayload =
//         event?.data?.after?.data?.() ??
//         event?.data?.data?.() ??
//         event?.data?.before?.data?.() ??
//         {};
//       const context: EventContext = event;
//       console.log(`🚀 Executing Firestore Trigger: ${trigger.triggerName}`);
//       await TriggerHandlerFactory.executeTrigger(trigger, data, context, event);
//     } catch (error) {
//       console.error(`❌ Error executing trigger "${trigger.triggerName}":`, error);
//     }
//   }
// }
