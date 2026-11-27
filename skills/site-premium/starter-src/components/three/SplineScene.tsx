"use client";
import Spline from "@splinetool/react-spline";

/** Use só com modelo 3D complexo. scene = URL .splinecode exportada do Spline. */
export default function SplineScene({ scene }: { scene: string }) {
  return <Spline scene={scene} />;
}
