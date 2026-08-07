// environment_config.ts
export abstract class EnvironmentConfig {
  static get emailUser(): string {
    return process.env.EMAIL_USER ?? '';
  }

  static get emailPass(): string {
    return process.env.EMAIL_PASS ?? '';
  }
}
