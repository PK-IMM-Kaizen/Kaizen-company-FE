<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const scrolled = ref(false)
const mobileOpen = ref(false)

const navItems = [
  { label: 'Beranda', path: '/public' },
  { label: 'Profil Organisasi', path: '/public/profile' },
  { label: 'Kepengurusan', path: '/public/management' },
  { label: 'Profil Bidang', path: '/public/division' },
  { label: 'Berita', path: '/public/news' },
  { label: 'Alumni', path: '/public/alumni' },
  { label: 'Kontak', path: '/public/contact' },
]

const handleScroll = () => {
  scrolled.value = window.scrollY > 20
}

onMounted(() => {
  window.addEventListener('scroll', handleScroll)
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
})
</script>

<template>
  <div>
    <nav
        class="fixed top-0 left-0 right-0 z-50 transition-all duration-300 bg-[var(--background)]"
        :class="scrolled ? 'border-b border-[var(--border)] shadow-sm' : 'border-b border-[var(--border)] shadow-none'"
    >
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="flex items-center justify-between h-16">

          <NuxtLink to="/" class="flex items-center">
            <Logo size="sm" />
          </NuxtLink>

          <div class="hidden lg:flex items-center gap-1">
            <NuxtLink
                v-for="item in navItems"
                :key="item.path"
                :to="item.path"
                class="px-3.5 py-2 text-[0.8125rem] font-semibold rounded transition-colors relative font-display tracking-[0.01em]"
                :class="route.path === item.path ? 'text-primary-brand' : 'text-[var(--text-secondary)] hover:text-primary-brand'"
            >
              {{ item.label }}
              <span
                  v-if="route.path === item.path"
                  class="absolute bottom-0 left-3.5 right-3.5 h-0.5 rounded-full bg-primary-brand"
              />
            </NuxtLink>
          </div>

          <div class="hidden lg:flex items-center gap-3">
            <NuxtLink to="/kaizen-company" class="btn-primary !px-[14px] !py-[6px] !text-xs">
              Kaizen Company
            </NuxtLink>
          </div>

          <button
              class="lg:hidden p-2 rounded relative z-[60]"
              @click="mobileOpen = !mobileOpen"
              aria-label="Menu"
          >
            <div class="w-5 flex flex-col gap-1">
              <span class="block h-0.5 bg-[var(--text-primary)] transition-all duration-300" :class="mobileOpen ? 'rotate-45 translate-y-1.5' : ''" />
              <span class="block h-0.5 bg-[var(--text-primary)] transition-all duration-300" :class="mobileOpen ? 'opacity-0' : ''" />
              <span class="block h-0.5 bg-[var(--text-primary)] transition-all duration-300" :class="mobileOpen ? '-rotate-45 -translate-y-1.5' : ''" />
            </div>
          </button>
        </div>
      </div>
    </nav>

    <Teleport to="body">
      <Transition
          enter-active-class="transition-opacity duration-300 ease-linear"
          enter-from-class="opacity-0"
          enter-to-class="opacity-100"
          leave-active-class="transition-opacity duration-300 ease-linear"
          leave-from-class="opacity-100"
          leave-to-class="opacity-0"
      >
        <div
            v-if="mobileOpen"
            class="fixed inset-0 bg-black/50 z-[55] lg:hidden backdrop-blur-sm"
            @click="mobileOpen = false"
        ></div>
      </Transition>

      <Transition
          enter-active-class="transition-transform duration-300 ease-in-out"
          enter-from-class="translate-x-full"
          enter-to-class="translate-x-0"
          leave-active-class="transition-transform duration-300 ease-in-out"
          leave-from-class="translate-x-0"
          leave-to-class="translate-x-full"
      >
        <div
            v-if="mobileOpen"
            class="fixed top-0 right-0 bottom-0 w-64 max-w-[80vw] bg-[var(--background)] shadow-2xl z-[55] lg:hidden flex flex-col pt-20 pb-6 px-4 overflow-y-auto"
        >
          <div class="flex-1 space-y-1">
            <NuxtLink
                v-for="item in navItems"
                :key="item.path"
                :to="item.path"
                @click="mobileOpen = false"
                class="block w-full text-left px-4 py-3 rounded-lg text-sm font-semibold transition-colors font-display"
                :class="route.path === item.path ? 'text-primary-brand bg-[rgba(200,16,46,0.08)]' : 'text-[var(--text-primary)] hover:bg-[var(--surface)]'"
            >
              {{ item.label }}
            </NuxtLink>
          </div>

          <div class="pt-6 mt-4 border-t border-[var(--border)]">
            <NuxtLink
                to="/kaizen-company"
                @click="mobileOpen = false"
                class="btn-primary w-full justify-center"
            >
              Kaizen Company
            </NuxtLink>
          </div>
        </div>
      </Transition>
    </Teleport>

    <div class="h-16"></div>
  </div>
</template>

