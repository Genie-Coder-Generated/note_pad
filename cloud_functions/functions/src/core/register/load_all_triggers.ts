import { FirestoreTriggerRegistrar } from './firestore_trigger_registrar';
import glob from 'glob';
import path from 'path';

async function loadAllTriggers() {
  const files = glob.sync(path.join(__dirname, '**/*.trigger.js'));
  const modules = await Promise.all(files.map((file) => import(file)));
  const triggers = modules.map((m) => Object.values(m)).flat();
  return FirestoreTriggerRegistrar.registerTriggers(triggers);
}

export const firestoreTriggers = await loadAllTriggers();
