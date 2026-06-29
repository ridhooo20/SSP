// src/app/login/page.tsx
import { LoginForm } from "../../components/login/LoginForm"; // <-- Diubah ke relative path

export default function LoginPage() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-slate-100 p-4">
      <div className="w-full max-w-md bg-white p-8 rounded-xl shadow-md border border-slate-200">
        <div className="mb-6 text-center">
          <h1 className="text-2xl font-bold text-slate-800">SSP Supporting</h1>
          <p className="text-sm text-slate-500">Silakan masuk ke akun Anda</p>
        </div>
        <LoginForm />
      </div>
    </div>
  );
}
