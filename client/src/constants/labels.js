export const REPAIR_TYPE_LABELS = {
  GENERAL: "ซ่อมทั่วไป",
  MAINTENANCE: "บำรุงรักษาตามระยะ",
  EMERGENCY: "ซ่อมฉุกเฉิน",
};

export const REPAIR_TYPE_BADGES = {
  GENERAL: {
    label: REPAIR_TYPE_LABELS.GENERAL,
    cls: "bg-slate-100 text-slate-700 border-slate-200/80",
  },
  MAINTENANCE: {
    label: REPAIR_TYPE_LABELS.MAINTENANCE,
    cls: "bg-emerald-50 text-emerald-700 border-emerald-200/80",
  },
  EMERGENCY: {
    label: REPAIR_TYPE_LABELS.EMERGENCY,
    cls: "bg-red-50 text-red-700 border-red-200/80",
  },
};

export const ALERT_TYPE_LABELS = {
  OIL_CHANGE: "เปลี่ยนถ่ายน้ำมันเครื่อง",
  TIRE_CHANGE: "เปลี่ยนยาง",
  GENERAL: "ซ่อมทั่วไป",
  MAINTENANCE: "บำรุงรักษาตามระยะ",
  EMERGENCY: "ซ่อมฉุกเฉิน",
  INSPECTION: "ตรวจสภาพรถ",
  OTHER: "อื่นๆ",
  เปลี่ยนถ่ายน้ำมันเครื่อง: "เปลี่ยนถ่ายน้ำมันเครื่อง",
  "เปลี่ยนยาง 4 เส้น": "เปลี่ยนยาง",
  เปลี่ยนยาง: "เปลี่ยนยาง",
};
