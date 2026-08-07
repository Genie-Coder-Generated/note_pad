import * as admin from "firebase-admin";

const db = admin.firestore();

export async function handleFunctionError(contextName: string, error: any, context: any) {
  console.error(`❌ ${contextName} ERROR:`, error);

  // Optional: Log error to Firestore for audit
  await db.collection("function_errors").add({
    context: contextName,
    error: error?.message ?? error,
    params: context?.params ?? {},
    timestamp: admin.firestore.FieldValue.serverTimestamp(),
  });
}
