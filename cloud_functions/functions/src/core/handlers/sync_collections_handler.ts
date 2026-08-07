import { TriggerEventType } from '../data/enum/trigger_event_type.enum';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { BaseHandler } from '../handlers/base_handler';
import { FirestoreDataUtil } from '../services/syncs/firestore_data_util';
import { DocumentPayload, EventContext } from '../type_def/types';
import { FieldMapUtil } from '../utils/field_map_util';
import { isSelfSync } from '../utils/is_self_sync';

export class SyncCollectionsHandler extends BaseHandler {
  async beforeExecute() {
    console.log('🔁 Preparing SyncCollectionsHandler...');
  }

  async execute(action: TriggerActionModel, data: DocumentPayload, context: EventContext, eventType: TriggerEventType, event?: any) {
    if (!action.targetPaths?.length) return;

    const fieldMap = FieldMapUtil.toFieldMap(action.targetFieldMappings);

    // Map single source document once
    const mappedDocs = FirestoreDataUtil.mapDocs([{ id: data.id ?? '', data }], fieldMap);

    for (const targetTemplate of action.targetPaths) {
      if (isSelfSync(targetTemplate, eventType, event, context)) {
        console.log(`⏭️ Skipped self-sync for ${targetTemplate}`);
        continue;
      }
      await FirestoreDataUtil.syncToTarget(targetTemplate, mappedDocs, data, context);
    }
  }

  async afterExecute() {
    console.log('✅ Completed SyncCollectionsHandler');
  }
}
















