"use client";
import { useRef } from "react";
import { gsap, ScrollTrigger, useGSAP } from "@/lib/gsap";
gsap.registerPlugin(ScrollTrigger, useGSAP);

/** Cards que andam na horizontal enquanto a página rola na vertical. */
export default function HorizontalScroll({ items }: { items: { title: string; text: string }[] }) {
  const root = useRef<HTMLElement>(null);
  const track = useRef<HTMLDivElement>(null);
  useGSAP(() => {
    const dist = () => track.current!.scrollWidth - window.innerWidth;
    gsap.to(track.current, {
      x: () => -dist(), ease: "none",
      scrollTrigger: { trigger: root.current, start: "top top", end: () => "+=" + dist(), pin: true, scrub: true, invalidateOnRefresh: true },
    });
  }, { scope: root });
  return (
    <section ref={root} className="overflow-hidden">
      <div ref={track} className="flex h-screen w-max items-center gap-8 px-[8vw]">
        {items.map((c) => (
          <article key={c.title} className="h-[60vh] w-[78vw] shrink-0 rounded-3xl border border-white/10 bg-white/5 p-10 md:w-[40vw]">
            <h3 className="text-4xl font-bold">{c.title}</h3>
            <p className="mt-4 text-lg opacity-80">{c.text}</p>
          </article>
        ))}
      </div>
    </section>
  );
}
