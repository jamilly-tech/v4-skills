"use client";
import { Canvas, useFrame } from "@react-three/fiber";
import { Environment, useGLTF } from "@react-three/drei";
import { useRef } from "react";
import type { Group } from "three";

/** Modelo .glb em /public que gira conforme o scroll. Ex.: <ScrollScene url="/modelo.glb" /> */
function Model({ url }: { url: string }) {
  const g = useRef<Group>(null);
  const { scene } = useGLTF(url);
  useFrame(() => {
    const p = window.scrollY / Math.max(1, document.body.scrollHeight - window.innerHeight);
    if (g.current) g.current.rotation.y = p * Math.PI * 2;
  });
  return <group ref={g}><primitive object={scene} /></group>;
}
export default function ScrollScene({ url }: { url: string }) {
  return (
    <Canvas camera={{ position: [0, 0, 4], fov: 40 }} dpr={[1, 2]}>
      <ambientLight intensity={0.7} />
      <Model url={url} />
      <Environment preset="city" />
    </Canvas>
  );
}
