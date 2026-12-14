import { describe, it, expect } from 'vitest';
import { formatPhone } from './format';

describe('formatPhone', () => {
  it('formats 10-digit mobile numbers with dashes', () => {
    expect(formatPhone('0812345678')).toBe('081-234-5678');
    expect(formatPhone('099-888-7766')).toBe('099-888-7766');
  });

  it('formats 9-digit Bangkok landlines starting with 02', () => {
    expect(formatPhone('021112222')).toBe('02-111-2222');
  });

  it('formats 9-digit provincial landlines', () => {
    expect(formatPhone('044611221')).toBe('044-611-221');
  });

  it('returns "-" when phone is empty, null, or undefined', () => {
    expect(formatPhone('')).toBe('-');
    expect(formatPhone(null)).toBe('-');
    expect(formatPhone(undefined)).toBe('-');
  });

  it('returns original value when length does not match 9 or 10 digits', () => {
    expect(formatPhone('12345')).toBe('12345');
  });
});
