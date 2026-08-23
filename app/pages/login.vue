<script setup lang="ts">
import { ref } from 'vue'
definePageMeta({
  layout: false
})

type Role = 'superadmin' | 'bpi' | 'medkom' | 'ekowir'

const email = ref('')
const password = ref('')
const error = ref('')
const loading = ref(false)

const demoAccounts = [
  { label: 'Super Admin', role: 'superadmin', email: 'superadmin@kaizen.id' },
  { label: 'BPI', role: 'bpi', email: 'bpi@kaizen.id' },
  { label: 'Medkom', role: 'medkom', email: 'medkom@kaizen.id' },
  { label: 'Ekowir', role: 'ekowir', email: 'ekowir@kaizen.id' },
]

const fillDemo = (demoEmail: string) => {
  email.value = demoEmail
  password.value = 'admin123'
}

const handleLogin = () => {
  loading.value = true
  error.value = ''

  setTimeout(() => {
    const acc = demoAccounts.find(a => a.email === email.value)

    if (acc && password.value === 'admin123') {
      navigateTo('/admin')
    } else {
      error.value = 'Email atau kata sandi tidak valid.'
    }

    loading.value = false
  }, 600)
}
</script>

<template>
  <div class="min-h-screen flex bg-[var(--background)]">

    <div class="hidden lg:flex flex-col justify-between p-12 w-96 flex-shrink-0 bg-[var(--primary)] shadow-2xl relative overflow-hidden">
      <div class="absolute top-0 right-0 w-64 h-64 bg-white opacity-5 rounded-full blur-3xl -translate-y-1/2 translate-x-1/3"></div>

      <div class="relative z-10">
        <Logo variant="white" size="md" />
      </div>

      <div class="flex justify-center relative z-10">
        <img
            src="/img/logo.jpg"
            alt="IMM Kaizen"
            class="w-40 h-40 object-contain mix-blend-screen drop-shadow-[0_0_24px_rgba(255,255,255,0.2)] brightness-110"
        />
      </div>

      <div class="relative z-10">
        <h2 class="text-2xl font-black text-white mb-3 font-display leading-tight">
          Panel Admin<br />IMM Kaizen
        </h2>
        <p class="text-sm leading-relaxed text-white/80">
          Masuk untuk mengelola konten, kepengurusan, produk Ekowir, dan data organisasi IMM Komisariat Kaizen.
        </p>
      </div>

      <div class="text-xs text-white/50 font-medium relative z-10">
        © 2024 IMM Kaizen · Kaizen Company V1
      </div>
    </div>

    <div class="flex-1 flex flex-col items-center justify-center p-6 relative">
      <div class="w-full max-w-sm">

        <div class="lg:hidden mb-8 flex justify-center">
          <Logo size="md" />
        </div>

        <h1 class="text-xl font-black mb-2 font-display text-[var(--text-primary)]">Masuk ke Dashboard</h1>
        <p class="text-sm mb-8 text-[var(--text-secondary)]">Gunakan akun yang telah diberikan oleh administrator.</p>

        <form @submit.prevent="handleLogin" class="space-y-5">
          <div>
            <label class="block text-sm font-semibold mb-1.5 text-[var(--text-primary)]">Email</label>
            <input
                type="email"
                v-model="email"
                class="w-full px-4 py-2.5 bg-[var(--surface)] border border-[var(--border)] rounded-lg focus:outline-none focus:border-[var(--primary)] focus:ring-1 focus:ring-[var(--primary)] transition-all text-[var(--text-primary)]"
                placeholder="nama@kaizen.id"
                required
            />
          </div>
          <div>
            <label class="block text-sm font-semibold mb-1.5 text-[var(--text-primary)]">Kata Sandi</label>
            <input
                type="password"
                v-model="password"
                class="w-full px-4 py-2.5 bg-[var(--surface)] border border-[var(--border)] rounded-lg focus:outline-none focus:border-[var(--primary)] focus:ring-1 focus:ring-[var(--primary)] transition-all text-[var(--text-primary)]"
                placeholder="••••••••"
                required
            />
          </div>

          <div v-if="error" class="p-3 rounded-lg text-xs bg-[var(--danger)]/10 text-[var(--danger)] border border-[var(--danger)]/30 font-medium">
            {{ error }}
          </div>

          <button
              type="submit"
              class="w-full justify-center px-4 py-2.5 bg-[var(--primary)] text-white rounded-lg font-bold font-display hover:opacity-90 transition-opacity disabled:opacity-50 disabled:cursor-not-allowed shadow-sm"
              :disabled="loading"
          >
            {{ loading ? 'Memverifikasi...' : 'Masuk' }}
          </button>
        </form>

        <div class="mt-8 p-5 rounded-xl bg-[var(--surface-2)] border border-[var(--border)]">
          <p class="text-xs font-bold mb-3 font-display text-[var(--text-primary)]">
            Demo — Klik untuk isi otomatis
          </p>
          <div class="grid grid-cols-2 gap-2.5">
            <button
                v-for="acc in demoAccounts"
                :key="acc.role"
                @click="fillDemo(acc.email)"
                type="button"
                class="text-xs px-3 py-2 rounded-lg font-semibold transition-all text-left bg-[var(--surface)] border border-[var(--border)] text-[var(--text-secondary)] hover:border-[var(--primary)] hover:text-[var(--primary)] font-display shadow-sm"
            >
              {{ acc.label }}
            </button>
          </div>
        </div>

        <button
            @click="navigateTo('/')"
            class="mt-8 text-sm w-full text-center transition-colors text-[var(--text-secondary)] font-medium hover:text-[var(--primary)] flex items-center justify-center gap-2"
        >
          <Icon name="mdi:arrow-left" class="w-4 h-4" />
          Kembali ke Halaman Utama
        </button>
      </div>
    </div>
  </div>
</template>