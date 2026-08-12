<template>
  <div class="min-h-screen flex bg-[var(--surface)]">
    <div
        v-if="sidebarOpen"
        class="fixed inset-0 z-20 lg:hidden bg-black/40"
        @click="sidebarOpen = false"
    ></div>

    <aside
        class="fixed lg:static inset-y-0 left-0 z-30 flex flex-col transition-transform duration-300 w-[220px] bg-[#111] shrink-0"
        :class="sidebarOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0'"
    >
      <div class="p-4 border-b border-[#222]">
        <Logo variant="white" size="sm" />
      </div>

      <div class="px-4 py-2 border-b border-[#222]">
        <span class="text-xs font-bold uppercase tracking-widest text-[var(--accent)] font-display">
          {{ currentRoleLabel }}
        </span>
      </div>

      <nav class="flex-1 py-3 overflow-y-auto">
        <NuxtLink
            v-for="item in menu"
            :key="item.path"
            :to="item.path"
            @click="sidebarOpen = false"
            class="w-full flex items-center gap-3 px-4 py-2.5 text-left text-xs font-semibold transition-all font-display border-l-[3px]"
            :class="
            route.path === item.path
              ? 'text-white bg-primary-brand border-[var(--accent)]'
              : 'text-[#888] bg-transparent border-transparent hover:text-white'
          "
        >
          <span class="text-sm">{{ item.icon }}</span>
          {{ item.label }}
        </NuxtLink>
      </nav>

      <div class="p-4 border-t border-[#222]">
        <button
            @click="handleLogout"
            class="w-full text-xs flex items-center gap-2 px-3 py-2 rounded transition-colors text-[#888] font-display font-semibold hover:text-white"
        >
          <span>⬡</span> Keluar
        </button>
      </div>
    </aside>

    <div class="flex-1 flex flex-col min-h-screen overflow-hidden">
      <header class="flex items-center justify-between px-5 py-3 bg-white border-b border-[var(--border)] shrink-0">
        <div class="flex items-center gap-3">
          <button class="lg:hidden p-1.5 rounded" @click="sidebarOpen = true">
            <div class="w-5 flex flex-col gap-1">
              <span class="block h-0.5 bg-gray-700" />
              <span class="block h-0.5 bg-gray-700" />
              <span class="block h-0.5 bg-gray-700" />
            </div>
          </button>
          <h1 class="text-sm font-black font-display">
            {{ currentPageLabel }}
          </h1>
        </div>
        <div class="flex items-center gap-3">
          <div class="text-right hidden sm:block">
            <p class="text-xs font-bold font-display">Admin Kaizen</p>
            <p class="text-xs text-[#888]">{{ currentRoleLabel }}</p>
          </div>
          <div class="w-8 h-8 rounded-full flex items-center justify-center text-white text-xs font-black bg-primary-brand font-display">
            {{ currentRoleLabel.charAt(0) }}
          </div>
        </div>
      </header>

      <main class="flex-1 overflow-auto p-5">
        <slot />
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRoute, navigateTo } from '#app'

const route = useRoute()

const sidebarOpen = ref(false)

const role = ref('superadmin')

const roleLabels: Record<string, string> = {
  superadmin: 'Super Admin',
  admin: 'Admin',
  editor: 'Editor'
}

const adminMenuByRole: Record<string, any[]> = {
  superadmin: [
    { path: '/admin', label: 'Dashboard', icon: '📊' },
    { path: '/admin/news', label: 'Berita', icon: '📰' },
    { path: '/admin/users', label: 'Pengguna', icon: '👥' },
    { path: '/admin/settings', label: 'Pengaturan', icon: '⚙️' }
  ],
  admin: [
    { path: '/admin', label: 'Dashboard', icon: '📊' },
    { path: '/admin/news', label: 'Berita', icon: '📰' }
  ]
}

const currentRoleLabel = computed(() => roleLabels[role.value] || 'User')
const menu = computed(() => adminMenuByRole[role.value] || [])

const currentPageLabel = computed(() => {
  const activeItem = menu.value.find(m => m.path === route.path)
  return activeItem?.label ?? 'Dashboard'
})

const handleLogout = () => {
  navigateTo('/')
}
</script>

