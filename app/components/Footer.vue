<script setup lang="ts">
const navLinks = [
  { label: 'Beranda', path: '/' },
  { label: 'Profil Organisasi', path: '/profile' },
  { label: 'Kepengurusan', path: '/management' },
  { label: 'Profil Bidang', path: '/division' },
]

const contentLinks = [
  { label: 'Berita & Dokumentasi', path: '/news' },
  { label: 'Produk Ekowir', path: '/ekowir' },
  { label: 'Alumni Inspiratif', path: '/alumni' },
  { label: 'Kontak', path: '/contact' },
]
</script>

<template>
  <footer class="bg-[var(--footer-bg)] border-t border-[var(--footer-border)] font-sans">
    <div class="h-[3px] bg-gradient-to-r from-primary-brand via-[var(--accent)] via-60% to-yellow-400"></div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-12">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-8 mb-10">

        <div class="md:col-span-2">
          <Logo variant="white" size="md" />

          <p class="mt-4 text-sm leading-relaxed text-[var(--footer-text-muted)] max-w-[320px]">
            Ikatan Mahasiswa Muhammadiyah Komisariat Kaizen — Bergerak, Berprestasi, Berkontribusi.
          </p>

          <div class="flex items-center gap-3 mt-5">
            <a
                href="#"
                aria-label="Instagram"
                class="w-9 h-9 rounded-lg flex items-center justify-center transition-all bg-[var(--footer-surface)] border border-[var(--footer-border)] text-[var(--footer-text-muted)] hover:bg-primary-brand hover:text-white hover:border-primary-brand shadow-sm"
            >
              <Icon name="lucide:instagram" class="w-4 h-4" />
            </a>
            <a
                href="#"
                aria-label="WhatsApp"
                class="w-9 h-9 rounded-lg flex items-center justify-center transition-all bg-[var(--footer-surface)] border border-[var(--footer-border)] text-[var(--footer-text-muted)] hover:bg-green-500 hover:text-white hover:border-green-500 shadow-sm"
            >
              <Icon name="mdi:whatsapp" class="w-5 h-5" />
            </a>
            <a
                href="#"
                aria-label="Email"
                class="w-9 h-9 rounded-lg flex items-center justify-center transition-all bg-[var(--footer-surface)] border border-[var(--footer-border)] text-[var(--footer-text-muted)] hover:bg-[var(--accent)] hover:text-white hover:border-[var(--accent)] shadow-sm"
            >
              <Icon name="lucide:mail" class="w-4 h-4" />
            </a>
          </div>
        </div>

        <div>
          <h4 class="text-xs font-bold uppercase tracking-widest mb-4 text-primary-brand font-display">
            Navigasi
          </h4>
          <ul class="space-y-2.5">
            <li v-for="item in navLinks" :key="item.path">
              <NuxtLink
                  :to="item.path"
                  class="text-sm transition-colors text-[var(--footer-text-muted)] hover:text-white flex items-center gap-1.5"
              >
                <span class="w-1 h-1 rounded-full bg-primary-brand opacity-0 transition-opacity" />
                {{ item.label }}
              </NuxtLink>
            </li>
          </ul>
        </div>

        <div>
          <h4 class="text-xs font-bold uppercase tracking-widest mb-4 text-primary-brand font-display">
            Konten
          </h4>
          <ul class="space-y-2.5">
            <li v-for="item in contentLinks" :key="item.path">
              <NuxtLink
                  :to="item.path"
                  class="text-sm transition-colors text-[var(--footer-text-muted)] hover:text-white flex items-center gap-1.5"
              >
                <span class="w-1 h-1 rounded-full bg-[var(--accent)] opacity-0 transition-opacity" />
                {{ item.label }}
              </NuxtLink>
            </li>
          </ul>
        </div>

      </div>

      <div class="border-t border-[var(--footer-border)] pt-6 flex flex-col sm:flex-row items-center justify-between gap-3">
        <p class="text-xs text-[var(--footer-text-muted)]">
          © 2026 IMM Komisariat Kaizen. Hak cipta dilindungi.
        </p>
        <p class="text-xs text-[var(--footer-text-muted)] font-medium">
          Kaizen Company V1
        </p>
      </div>
    </div>
  </footer>
</template>

<style scoped>
a:hover > span.w-1 {
  opacity: 1;
}
</style>