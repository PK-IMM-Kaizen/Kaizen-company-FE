<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const supabase = useSupabaseClient()
const user = useSupabaseUser()

const handleLogout = async () => {
  await supabase.auth.signOut()
  navigateTo('/login')
}
</script>

<template>
  <div class="p-8">
    <h1 class="text-3xl font-bold text-gray-800">Admin Dashboard</h1>
    <p class="mt-2">Selamat datang, <span class="font-semibold">{{ user?.email }}</span>!</p>

    <button @click="handleLogout" class="mt-6 px-4 py-2 bg-red-600 text-white font-medium rounded hover:bg-red-700">
      Logout
    </button>
  </div>
</template>