"use client";
import gsap from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import { useGSAP } from "@gsap/react";

let done = false;
export function setupGsap() {
  if (done || typeof window === "undefined") return gsap;
  gsap.registerPlugin(ScrollTrigger, useGSAP);
  done = true;
  return gsap;
}
export { gsap, ScrollTrigger, useGSAP };
