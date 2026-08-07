import { FieldMapModel } from '../models/firestore_trigger.model';
import { FieldMap } from '../core/types';


/**
 * 🔁 FieldMapUtil
 * Responsible for converting and applying field mappings.
 * - Converts model arrays to Record<string, string>
 * - Applies mappings to transform data payloads
 *
 * Design: SRP | DRY | Open/Closed
 */
 
// toFieldMap creates: { targetField: sourceField }
//
//applyMapping uses: targetField ← sourceField

export abstract class FieldMapUtil {
  /**
   * Maps an array of FieldMapModel to a standard Record<string, string> object.
   * Creates reverse mapping: targetField → sourceField
   */
  static toFieldMap(fieldMappings?: FieldMapModel[]): FieldMap {
    if (!fieldMappings?.length) return null;
    
    return fieldMappings.reduce((acc: Record<string, string>, model) => {
      acc[model.to] = model.from;  // Remove the ! - it's not needed
      return acc;
    }, {});
  }

  /**
   * Applies field mapping to the source data.
   * Uses reverse mapping: looks up source by target field
   */
  static applyMapping(data: Record<string, any>, fieldMap?: FieldMap): Record<string, any> {
    if (!fieldMap) return { ...data };

    const result: Record<string, any> = {};
    for (const [targetField, sourceField] of Object.entries(fieldMap)) {
      if (data[sourceField] !== undefined) {
        result[targetField] = data[sourceField];
      }
    }
    return result;
  }
}














