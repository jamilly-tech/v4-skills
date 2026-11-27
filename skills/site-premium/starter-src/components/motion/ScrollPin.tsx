"use client";
import { useRef } from "react";
import gsap from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import { useGSAP } from "@gsap/react";

gsap.registerPlugin(ScrollTrigger, useGSAP);

/** Seção fixada no scroll: o texto interno anima de 0 a 1 conforme rola. */
export default function ScrollPin({ title }: { title: string }) {
  const root = useRef<HTMLElement>(null);
  useGSAP(
    () => {
      gsap.fromTo(
        ".pin-text",
        { opacity: 0.1, scale: 0.8 },
        {
          opacity: 1,
          scale: 1,
          ease: "none",
          scrollTrigger: { trigger: root.current, start: "top top", end: "+=100%", scrub: true, pin: true },
        }
      );
    },
    { scope: root }
  );
  return (
    <section ref={root} className="grid h-screen place-items-center">
      <h2 className="pin-text text-6xl font-bold md:text-8xl">{title}</h2>
    </section>
  );
}
