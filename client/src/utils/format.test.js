import { describe, it, expect } from 'vitest';
import { formatPhone, formatDate, formatCurrency } from './format';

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

describe('formatDate', () => {
  it('formats ISO date strings in Thai short format', () => {
    const formatted = formatDate('2026-09-15T00:00:00.000Z');
    expect(formatted).toContain('2569');
  });

  it('returns fallback for empty or invalid dates', () => {
    expect(formatDate('')).toBe('-');
    expect(formatDate(null)).toBe('-');
    expect(formatDate('not-a-date')).toBe('-');
    expect(formatDate(null, null)).toBeNull();
  });
});

describe('formatCurrency', () => {
  it('formats numbers with Baht symbol and comma separators', () => {
    expect(formatCurrency(12500)).toBe('฿12,500');
    expect(formatCurrency('4500')).toBe('฿4,500');
    expect(formatCurrency(0)).toBe('฿0');
  });

  it('returns fallback for null, undefined, or NaN', () => {
    expect(formatCurrency(null)).toBe('฿0');
    expect(formatCurrency(undefined)).toBe('฿0');
    expect(formatCurrency('abc')).toBe('฿0');
  });
});
