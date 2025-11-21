import { customAlphabet } from 'nanoid';

export class CodeGeneratorUtil {
  /**
   * Generate a unique alphanumeric code for parent-child linking
   * @param length - Length of the code (default: 8)
   * @returns Unique code string
   */
  static generateLinkCode(length: number = 8): string {
    // Use only uppercase letters and numbers for easy typing
    const alphabet = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const nanoid = customAlphabet(alphabet, length);
    return nanoid();
  }

  /**
   * Generate a random verification code
   * @param length - Length of the code (default: 6)
   * @returns Numeric code string
   */
  static generateVerificationCode(length: number = 6): string {
    const alphabet = '0123456789';
    const nanoid = customAlphabet(alphabet, length);
    return nanoid();
  }
}
