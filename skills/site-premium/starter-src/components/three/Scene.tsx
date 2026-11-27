"use client";
import { Canvas, useFrame } from "@react-three/fiber";
import { Float, Environment } from "@react-three/drei";
import { useRef } from "react";
import type { Mesh } from "three";

function Shape() {
  const ref = useRef<Mesh>(null);
  useFrame((_, d) => {
    if (ref.current) ref.current.rotation.y += d * 0.4;
  });
  return (
    <Float speed={1.5} floatIntensity={1.2}>
      <mesh ref={ref}>
        <icosahedronGeometry args={[1.3, 1]} />
        <meshStandardMaterial color="#6d5efc" metalness={0.8} roughness={0.2} />
      </mesh>
    </Float>
  );
}

export default function Scene() {
  return (
    <Canvas camera={{ position: [0, 0, 5], fov: 45 }} dpr={[1, 2]}>
      <ambientLight intensity={0.6} />
      <Shape />
      <Environment preset="city" />
    </Canvas>
  );
}
