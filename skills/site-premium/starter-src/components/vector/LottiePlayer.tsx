"use client";
import { Lottie } from "lottie-react";

/** Passe o JSON importado: <LottiePlayer data={require("./anim.json")} /> */
export default function LottiePlayer({ data, loop = true }: { data: object; loop?: boolean }) {
  return <Lottie src={data} loop={loop} />;
}
