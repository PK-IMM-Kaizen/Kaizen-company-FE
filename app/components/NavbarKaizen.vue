<script setup lang="ts">
import { ref, watch } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const open = ref(false)

watch(() => route.path, () => {
  open.value = false
})

const NAV_LINKS = [
  { to: '/kaizen-company', label: 'Pengenalan' },
  { to: '/kaizen-company/produk', label: 'Produk' },
  { to: '/kaizen-company/layanan', label: 'Layanan' },
  { to: '/kaizen-company/portofolio', label: 'Portofolio' },
  { to: '/kaizen-company/tim', label: 'Tim & Kapabilitas' },
]

const isActive = (to: string) => {
  return to === '/kaizen-company'
      ? route.path === '/kaizen-company'
      : route.path.startsWith(to)
}
</script>

<template>
  <header class="fixed top-0 left-0 right-0 z-50 bg-canvas/95 backdrop-blur-sm border-b border-white/[0.06] font-sans">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center h-16 gap-6">

        <NuxtLink
            to="/public"
            class="flex items-center gap-1.5 text-xs text-white/40 hover:text-white/70 transition-colors flex-shrink-0"
        >
          <Icon name="ph:arrow-left-bold" class="text-sm" />
          IMM Kaizen
        </NuxtLink>

        <div class="w-px h-5 bg-white/10" />

        <NuxtLink to="/kaizen-company" class="flex items-center gap-3 flex-shrink-0">
          <img src="~~~/public/img/logo.jpg" alt="IMM Kaizen" class="w-7 h-7 object-cover rounded-full opacity-90" />
          <div class="flex flex-col leading-none">
            <span class="text-white font-extrabold text-sm tracking-wide">KAIZEN</span>
            <span class="text-brand text-[9px] font-bold tracking-widest uppercase">Company</span>
          </div>
        </NuxtLink>

        <nav class="hidden lg:flex items-center gap-1 ml-auto">
          <NuxtLink
              v-for="link in NAV_LINKS"
              :key="link.to"
              :to="link.to"
              class="px-3 py-2 text-xs font-semibold rounded transition-colors"
              :class="isActive(link.to) ? 'text-white bg-white/10' : 'text-white/50 hover:text-white hover:bg-white/5'"
          >
            {{ link.label }}
          </NuxtLink>

          <a
              href="mailto:kaizen@immkaizen.org"
              class="ml-3 bg-brand text-white text-xs font-bold px-4 py-2 rounded-lg hover:bg-brand-dark transition-colors"
          >
            Kolaborasi
          </a>
        </nav>

        <button
            class="lg:hidden ml-auto p-2 text-white/60 hover:text-white"
            @click="open = !open"
        >
          <Icon :name="open ? 'ph:x-bold' : 'ph:list-bold'" class="text-xl" />
        </button>
      </div>
    </div>

    <div v-if="open" class="lg:hidden border-t border-white/[0.06] bg-canvas">
      <div class="px-4 py-3 flex flex-col gap-1">
        <NuxtLink
            v-for="link in NAV_LINKS"
            :key="link.to"
            :to="link.to"
            class="px-3 py-2.5 text-sm font-medium rounded transition-colors"
            :class="isActive(link.to) ? 'text-white bg-white/10' : 'text-white/60 hover:text-white hover:bg-white/5'"
        >
          {{ link.label }}
        </NuxtLink>
        <a href="mailto:kaizen@immkaizen.org" class="mt-2 bg-brand text-white text-sm font-bold px-4 py-2.5 rounded-lg text-center">
          Kolaborasi
        </a>
      </div>
    </div>
  </header>
</template>