export function applyCounterRules(value: number, data: any, rules?: CounterRule[]): number {
  if (!rules || rules.length === 0) return value;

  for (const rule of rules) {
    switch (rule.type) {
      case 'discount': {
        const cfg = rule.config;
        const createAt = new Date(data.createAt);
        const start = new Date(cfg.startDate);
        const end = new Date(cfg.endDate);

        if (createAt >= start && createAt <= end) {
          value = value * (1 - (cfg.percentage ?? 0) / 100);
        }
        break;
      }
      case 'tiered': {
        const tiers = rule.config.tiers || [];
        for (const tier of tiers) {
          if (value >= tier.min && value <= tier.max) {
            value = value * (tier.multiplier ?? 1);
          }
        }
        break;
      }
      case 'conditional': {
        const cond = rule.config; // e.g., { field: "status", value: "completed", multiplier: 1.2 }
        if (data[cond.field] === cond.value) {
          value = value * (cond.multiplier ?? 1);
        }
        break;
      }
    }
  }

  return value;
}