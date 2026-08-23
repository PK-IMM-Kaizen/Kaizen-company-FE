<template>
  <footer class="border-t border-white/[0.06] py-10 font-sans">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-4">
      <div class="flex items-center gap-3">
        <img src="~~~/public/img/logo.jpg" alt="IMM Kaizen" class="w-7 h-7 object-cover rounded-full opacity-70" />
        <span class="text-white/40 text-xs">Kaizen Company — Bagian dari IMM Kaizen</span>
      </div>

      <NuxtLink to="/app/pages" class="text-xs text-white/30 hover:text-white/60 transition-colors">
        Kembali ke IMM Kaizen &rarr;
      </NuxtLink>
    </div>
  </footer>
</template>