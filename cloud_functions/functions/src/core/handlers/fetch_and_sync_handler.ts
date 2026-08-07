import { FieldMapUtil } from '../utils/field_map_util';
import { BaseHandler } from './base_handler';
import { FirestoreDataUtil } from '../services/syncs/firestore_data_util';
import { DocumentPayload, EventContext } from '../type_def/types';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { TriggerEventType } from '../data/enum/trigger_event_type.enum';

export class FetchAndSyncHandler extends BaseHandler {
    async execute(action: TriggerActionModel, data: DocumentPayload, context: EventContext, eventType: TriggerEventType,) {
        if (!action.fetchPath || !action.targetPaths?.length) return;

        // 1️⃣ Fetch source data
        const docs = await FirestoreDataUtil.fetchSourceData(action.fetchPath, data, context, { mode: 'data', fields: action.fetchFields });
        if (!docs?.length) return;

        // 2️⃣ Map fields once
        const fieldMap = FieldMapUtil.toFieldMap(action.targetFieldMappings);
        const mappedDocs = FirestoreDataUtil.mapDocs(docs, fieldMap);

        // 3️⃣ Sync to all target paths
        for (const target of action.targetPaths) {
            await FirestoreDataUtil.syncToTarget(target, mappedDocs, data, context);
        }
    }
}


