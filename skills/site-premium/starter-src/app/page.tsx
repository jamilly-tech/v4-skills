"use client";
import dynamic from "next/dynamic";
import Reveal from "@/components/motion/Reveal";
import ScrollPin from "@/components/motion/ScrollPin";
import SplitReveal from "@/components/motion/SplitReveal";
import HorizontalScroll from "@/components/motion/HorizontalScroll";
import Parallax from "@/components/motion/Parallax";
import Marquee from "@/components/motion/Marquee";
import MagneticButton from "@/components/motion/MagneticButton";

const Scene = dynamic(() => import("@/components/three/Scene"), { ssr: false });

export default function Home() {
  return (
    <main>
      <section className="relative grid h-screen place-items-center overflow-hidden">
        <div className="absolute inset-0 -z-10"><Scene /></div>
        <div className="text-center">
          <Reveal><h1 className="text-6xl font-bold tracking-tight md:text-8xl">Site Premium</h1></Reveal>
          <Reveal delay={0.2}><div className="mt-8"><MagneticButton href="#contato">Falar agora</MagneticButton></div></Reveal>
        </div>
      </section>
      <Marquee words={["Estratégia", "Design", "Movimento", "Resultado"]} />
      <ScrollPin title="Scroll com GSAP" />
      <section className="grid min-h-screen place-items-center px-6">
        <SplitReveal text="Cada seção revela com intenção" className="max-w-4xl text-center text-5xl font-bold md:text-7xl" />
      </section>
      <HorizontalScroll items={[
        { title: "Diagnóstico", text: "Entendemos o negócio antes do pixel." },
        { title: "Criação", text: "Identidade, layout e movimento juntos." },
        { title: "Publicação", text: "Vercel, SEO e performance." },
      ]} />
      <section className="grid h-screen place-items-center"><Parallax><p className="text-3xl">Parallax com Framer Motion</p></Parallax></section>
      <section id="contato" className="grid h-[60vh] place-items-center"><Reveal><MagneticButton href="https://wa.me/">Chamar no WhatsApp</MagneticButton></Reveal></section>
    </main>
  );
}
