import * as admin from 'firebase-admin';
import { DocumentPayload, EventContext } from '../type_def/types';
import { TriggerActionModel } from '../data/models/trigger_action.model';
import { TriggerEventType } from '../data/enum/trigger_event_type.enum';


export abstract class BaseHandler {
    protected readonly db = admin.firestore();

    /**
     * Main execution entry point for all concrete handlers.
     * Must be implemented by each derived handler.
     */
    abstract execute(
        action: TriggerActionModel,
        data: DocumentPayload,
        context: EventContext,
        eventType?: TriggerEventType,
        event?: any
    ): Promise<void>;

    /**
     * Optional hook for pre-execution logic.
     * Subclasses may override to perform validation or setup.
     */
    async beforeExecute?(
        action: TriggerActionModel,
        data: DocumentPayload,
        context: EventContext
    ): Promise<void>;

    /**
     * Optional hook for post-execution logic.
     * Subclasses may override to perform cleanup or side-effects.
     */
    async afterExecute?(
        action: TriggerActionModel,
        data: DocumentPayload,
        context: EventContext
    ): Promise<void>;
}
