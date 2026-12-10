import Image from "next/image";

export default function Home() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center bg-slate-950 text-white">
      <h1>Next.js Docker Deployment - Version 2</h1>
      <h1 className="text-4xl font-bold">
        Deployment Lab
      </h1>


      <p className="mt-4 text-slate-400">
        Next.js + Docker + GitHub Actions
      </p>

      <div className="mt-8 rounded-lg border border-slate-700 p-6 text-center">
        <p>Application Version</p>

        <h2 className="mt-2 text-3xl font-bold">
          1.0.0
        </h2>

        <p className="mt-4 text-green-400">
          Application is running
        </p>
      </div>
    </main>
  );
}