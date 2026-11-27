"use client";
import { useRef } from "react";
import { motion, useMotionValue, useSpring } from "framer-motion";

/** CTA com atração magnética. Cor do CTA: verde (padrão da casa). */
export default function MagneticButton({ href, children }: { href: string; children: React.ReactNode }) {
  const ref = useRef<HTMLAnchorElement>(null);
  const x = useSpring(useMotionValue(0), { stiffness: 200, damping: 15 });
  const y = useSpring(useMotionValue(0), { stiffness: 200, damping: 15 });
  return (
    <motion.a
      ref={ref} href={href} style={{ x, y }}
      onMouseMove={(e) => {
        const r = ref.current!.getBoundingClientRect();
        x.set((e.clientX - r.left - r.width / 2) * 0.25);
        y.set((e.clientY - r.top - r.height / 2) * 0.25);
      }}
      onMouseLeave={() => { x.set(0); y.set(0); }}
      className="inline-block rounded-full bg-[#16a34a] px-8 py-4 text-lg font-semibold text-white"
    >{children}</motion.a>
  );
}
