import { firestoreTriggers } from './src/triggers';

// 🔥 Export all registered triggers for Cloud Functions
export = {
  ...firestoreTriggers,
};
