import * as admin from 'firebase-admin';
import { BaseHandler } from './base_handler';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { DocumentPayload, EventContext } from '../type_def/types';
import { TriggerEventType } from '../data/enum/trigger_event_type.enum';
import { FirestorePathUtil } from '../utils/firestore_path_util';
import { isSelfSync } from '../utils/is_self_sync';
import { CounterModel } from '../data/models/counter_model.model';
import { applyCounterRules } from '../services/counter/apply_counter_rules';


/**
 * 🔢 FieldCounterHandler
 * Maintains counters across Firestore documents (e.g., totalOrders, totalLikes).
 */
export class FieldCounterHandler extends BaseHandler {
    async beforeExecute(action: TriggerActionModel, data: DocumentPayload, context: EventContext) {
        console.log('🔢 Preparing FieldCounterHandler...');
    }

    async execute(action: TriggerActionModel,  data: DocumentPayload, context: EventContext, eventType: TriggerEventType, event?: any, ): Promise<void> {
        if (!action.targetPaths?.length || !action.counterFields?.length) return;

        for (const template of action.targetPaths) {
            const targetPath = FirestorePathUtil.resolvePath(template, data, context);

            // Skip self-counters
            if (isSelfSync(targetPath, eventType, event, context)) {
                console.log(`⏭️ Skipped self-counter for ${targetPath}`);
                continue;
            }

            const [collectionPath, docId] = FirestorePathUtil.splitPath(targetPath);
            const updateData = this.buildCounterUpdateData(action.counterFields, data);

            if (Object.keys(updateData).length > 0) {
                await this.db.collection(collectionPath).doc(docId).set(updateData, { merge: true });
                console.log(`✅ Updated counters → ${collectionPath}/${docId}`, updateData);
            }
        }
    }

    async afterExecute() {
        console.log('✅ Completed FieldCounterHandler');
    }

    /**
     * Builds Firestore update data for counter fields.
     */
    private buildCounterUpdateData(counterFields: CounterModel[], data: DocumentPayload): Record<string, any> {
        const updateData: Record<string, any> = {};

        for (const counter of counterFields) {
            let value = 0;

            if (counter.operation === 'delta' && data.before && data.after && counter.from) {
                value = (data.after[counter.from] ?? 0) - (data.before[counter.from] ?? 0);
            } else if (counter.from) {
                value = data[counter.from] ?? 0;
            } else if (counter.amount != null) {
                value = counter.amount;
            }

//             if (counter.rules) {
//                 // Apply conditional rules
//                 value = applyCounterRules(value, data, counter.rules);
//             }


            if (counter.operation === 'decrement') value = -Math.abs(value);

            if (value !== 0) {
                updateData[counter.to] = admin.firestore.FieldValue.increment(value);
            }
        }

        return updateData;
    }

}





















