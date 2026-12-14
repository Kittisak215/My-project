export default function BrandLogo({ size = 32, className = "" }) {
  return (
    <img
      src="/logo.svg"
      alt="V-Maintenance Logo"
      width={size}
      height={size}
      className={className}
    />
  );
}
