"use client";
import { useRive } from "@rive-app/react-canvas";

/** src = caminho do .riv em /public, ex: "/anim.riv" */
export default function RivePlayer({ src, className }: { src: string; className?: string }) {
  const { RiveComponent } = useRive({ src, autoplay: true });
  return <RiveComponent className={className} />;
}
