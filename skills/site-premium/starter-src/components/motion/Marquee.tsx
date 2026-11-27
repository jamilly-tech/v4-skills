"use client";
import { motion } from "framer-motion";
export default function Marquee({ words }: { words: string[] }) {
  const row = [...words, ...words];
  return (
    <div className="overflow-hidden py-6">
      <motion.div className="flex w-max gap-12 text-5xl font-bold uppercase" animate={{ x: ["0%", "-50%"] }} transition={{ duration: 25, ease: "linear", repeat: Infinity }}>
        {row.map((w, i) => <span key={i}>{w}</span>)}
      </motion.div>
    </div>
  );
}
