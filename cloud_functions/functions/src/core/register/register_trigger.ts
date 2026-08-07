import { FireStoreTriggerModel } from "../data/models/fire_store_trigger_model.model";
import { FirestoreTriggerRegistrar } from "./firestore_trigger_registrar";

/**
 * Shortcut for a single Firestore trigger.
 */
export function registerTrigger(trigger: FireStoreTriggerModel) {
  return FirestoreTriggerRegistrar.registerTriggers([trigger]);
}
