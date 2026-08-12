<script setup lang="ts">
useHead({
  title: 'Halaman Dalam Pengembangan - IMM Kaizen'
})
</script>

<template>
  <div class="min-h-[85vh] bg-[var(--background)] flex items-center justify-center px-4 py-16 relative overflow-hidden font-sans">

    <div class="absolute inset-0 bg-[radial-gradient(ellipse_at_top,_var(--tw-gradient-stops))] from-primary-brand/10 via-transparent to-transparent pointer-events-none"></div>
    <div class="absolute -top-32 -right-32 w-96 h-96 bg-[var(--accent)]/10 rounded-full blur-3xl pointer-events-none"></div>
    <div class="absolute -bottom-32 -left-32 w-96 h-96 bg-primary-brand/10 rounded-full blur-3xl pointer-events-none"></div>

    <div class="max-w-xl w-full text-center relative z-10">

      <div class="relative inline-flex items-center justify-center mb-8">
        <div class="absolute inset-0 rounded-2xl bg-gradient-to-tr from-primary-brand to-[var(--accent)] blur-lg opacity-30 animate-pulse"></div>
        <div class="relative w-24 h-24 rounded-2xl bg-[var(--surface)] border border-[var(--border)] flex items-center justify-center shadow-xl">
          <Icon name="lucide:construction" class="w-12 h-12 text-[var(--accent)]" />
        </div>

        <div class="absolute -bottom-1 -right-1 w-8 h-8 rounded-full bg-primary-brand text-white flex items-center justify-center shadow-md">
          <Icon name="lucide:hammer" class="w-4 h-4" />
        </div>
      </div>

      <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-primary-brand/10 border border-primary-brand/20 text-primary-brand text-xs font-bold uppercase tracking-wider mb-4">
        <span class="w-2 h-2 rounded-full bg-primary-brand animate-ping"></span>
        Tahap Pengembangan
      </div>

      <h1 class="text-3xl sm:text-4xl font-black text-[var(--text-primary)] mb-4 leading-tight">
        Halaman Sedang Disiapkan
      </h1>

      <p class="text-sm sm:text-base text-[var(--text-secondary)] leading-relaxed mb-8 max-w-md mx-auto font-medium">
        Fitur ini sedang dalam proses pembangunan oleh tim IMM Kaizen untuk memberikan pengalaman terbaik bagi Anda.
      </p>

      <div class="bg-[var(--surface)] border border-[var(--border)] rounded-xl p-5 mb-8 shadow-sm text-left flex items-start gap-4">
        <div class="p-2.5 rounded-lg bg-primary-brand/10 text-primary-brand shrink-0">
          <Icon name="lucide:sparkles" class="w-5 h-5" />
        </div>
        <div>
          <h4 class="text-xs font-bold text-[var(--text-primary)] uppercase tracking-wider mb-1">
            Apa yang akan hadir?
          </h4>
          <p class="text-xs text-[var(--text-secondary)] leading-normal">
            Pembaruan konten, integrasi data organisasi, serta katalog lengkap akan segera diluncurkan secara bertahap.
          </p>
        </div>
      </div>

      <div class="flex flex-col sm:flex-row items-center justify-center gap-3">
        <button
            @click="$router.back()"
            class="w-full sm:w-auto px-6 py-3 rounded-lg border border-[var(--border)] text-[var(--text-primary)] font-semibold text-sm hover:bg-[var(--surface)] transition-all flex items-center justify-center gap-2"
        >
          <Icon name="lucide:arrow-left" class="w-4 h-4" />
          Kembali
        </button>

        <NuxtLink
            to="/"
            class="w-full sm:w-auto px-6 py-3 rounded-lg bg-primary-brand text-white font-bold text-sm hover:bg-red-800 transition-all shadow-md flex items-center justify-center gap-2"
        >
          <Icon name="lucide:home" class="w-4 h-4" />
          Ke Beranda
        </NuxtLink>
      </div>

    </div>
  </div>
</template>

