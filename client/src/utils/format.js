/**
 * Format phone number for display with dashes:
 * - Mobile 10-digit (06x, 08x, 09x): 081-234-5678
 * - Bangkok Landline 9-digit (02): 02-111-2222
 * - Provincial Landline 9-digit (03x, 04x, 05x, 07x): 044-611-221
 */
export function formatPhone(phone) {
  if (!phone) return '-';
  const cleaned = String(phone).replace(/\D/g, '');

  if (cleaned.length === 10) {
    return cleaned.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
  }

  if (cleaned.length === 9) {
    if (cleaned.startsWith('02')) {
      return cleaned.replace(/(\d{2})(\d{3})(\d{4})/, '$1-$2-$3');
    }
    return cleaned.replace(/(\d{3})(\d{3})(\d{3})/, '$1-$2-$3');
  }

  return phone;
}

/**
 * Format a date string or Date into Thai short date (e.g., "14 ธ.ค. 2569").
 */
export function formatDate(dateInput, fallback = '-') {
  if (!dateInput) return fallback;
  const date = new Date(dateInput);
  if (Number.isNaN(date.getTime())) return fallback;

  return new Intl.DateTimeFormat('th-TH', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
  }).format(date);
}

/**
 * Format a numeric value as Thai Baht currency (e.g., "฿12,500").
 */
export function formatCurrency(amount, fallback = '฿0') {
  if (amount === null || amount === undefined || amount === '') return fallback;
  const num = Number(amount);
  if (Number.isNaN(num)) return fallback;
  return `฿${num.toLocaleString('th-TH')}`;
}
