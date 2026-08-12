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
  <div class="min-h-screen flex bg-[#F7F6F5]">

    <div class="hidden lg:flex flex-col justify-between p-12 w-96 flex-shrink-0 bg-gradient-to-br from-[#C8102E] to-[#9B0D22]">
      <Logo variant="white" size="md" />

      <div class="flex justify-center">
        <img
            src="../../public/img/logo.jpg"
            alt="IMM Kaizen"
            class="w-40 h-40 object-contain mix-blend-screen drop-shadow-[0_0_24px_rgba(245,196,0,0.3)] brightness-110"
        />
      </div>

      <div>
        <h2 class="text-2xl font-black text-white mb-3 font-['Montserrat',sans-serif]">
          Panel Admin<br />IMM Kaizen
        </h2>
        <p class="text-sm leading-relaxed text-white/70">
          Masuk untuk mengelola konten, kepengurusan, produk Ekowir, dan data organisasi IMM Komisariat Kaizen.
        </p>
      </div>

      <div class="text-xs text-white/40">
        © 2024 IMM Kaizen · Kaizen Company V1
      </div>
    </div>

    <div class="flex-1 flex flex-col items-center justify-center p-6">
      <div class="w-full max-w-sm">
        <div class="lg:hidden mb-8 flex justify-center">
          <Logo size="md" />
        </div>

        <h1 class="text-xl font-black mb-1 font-['Montserrat',sans-serif]">Masuk ke Dashboard Pengurus</h1>
        <p class="text-sm mb-8 text-[#888]">Gunakan akun yang telah diberikan oleh administrator.</p>

        <form @submit.prevent="handleLogin" class="space-y-4">
          <div>
            <label class="block text-sm font-semibold mb-1 text-[#333]">Email</label>
            <input
                type="email"
                v-model="email"
                class="w-full px-4 py-2 border border-[#E0DEDC] rounded focus:outline-none focus:border-[#C8102E]"
                placeholder="nama@kaizen.id"
                required
            />
          </div>
          <div>
            <label class="block text-sm font-semibold mb-1 text-[#333]">Kata Sandi</label>
            <input
                type="password"
                v-model="password"
                class="w-full px-4 py-2 border border-[#E0DEDC] rounded focus:outline-none focus:border-[#C8102E]"
                placeholder="••••••••"
                required
            />
          </div>

          <div v-if="error" class="p-3 rounded text-xs bg-[#FEF2F4] text-[#C8102E] border border-[#FECDD3]">
            {{ error }}
          </div>

          <button
              type="submit"
              class="w-full justify-center px-4 py-2 bg-[#C8102E] text-white rounded font-semibold hover:bg-[#9B0D22] transition-colors disabled:opacity-70 disabled:cursor-not-allowed"
              :disabled="loading"
          >
            {{ loading ? 'Memverifikasi...' : 'Masuk' }}
          </button>
        </form>

<!--        <div class="mt-8 p-4 rounded bg-[#F7F6F5] border border-[#E0DEDC]">-->
<!--          <p class="text-xs font-bold mb-3 font-['Montserrat',sans-serif] text-[#555]">-->
<!--            Demo — Klik untuk isi otomatis (password: admin123)-->
<!--          </p>-->
<!--          <div class="grid grid-cols-2 gap-2">-->
<!--            <button-->
<!--                v-for="acc in demoAccounts"-->
<!--                :key="acc.role"-->
<!--                @click="fillDemo(acc.email)"-->
<!--                type="button"-->
<!--                class="text-xs px-3 py-1.5 rounded font-semibold transition-colors text-left bg-white border border-[#E0DEDC] text-[#333] hover:border-[#C8102E] font-['Montserrat',sans-serif]"-->
<!--            >-->
<!--              {{ acc.label }}-->
<!--            </button>-->
<!--          </div>-->
<!--        </div>-->

        <button
            @click="navigateTo('/')"
            class="mt-6 text-xs w-full text-center transition-colors text-[#888] font-['Montserrat',sans-serif] hover:text-[#333]"
        >
          ← Kembali ke Halaman Utama
        </button>
      </div>
    </div>
  </div>
</template>

