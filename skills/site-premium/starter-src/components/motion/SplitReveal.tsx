"use client";
import { useRef } from "react";
import { gsap, ScrollTrigger, useGSAP } from "@/lib/gsap";
gsap.registerPlugin(ScrollTrigger, useGSAP);

/** Título que entra palavra por palavra ao aparecer na tela. */
export default function SplitReveal({ text, className }: { text: string; className?: string }) {
  const ref = useRef<HTMLHeadingElement>(null);
  useGSAP(() => {
    gsap.from(".w", {
      yPercent: 110, opacity: 0, stagger: 0.06, duration: 0.9, ease: "power4.out",
      scrollTrigger: { trigger: ref.current, start: "top 85%" },
    });
  }, { scope: ref });
  return (
    <h2 ref={ref} className={className} aria-label={text}>
      {text.split(" ").map((w, i) => (
        <span key={i} className="inline-block overflow-hidden align-bottom" aria-hidden>
          <span className="w inline-block">{w}&nbsp;</span>
        </span>
      ))}
    </h2>
  );
}
