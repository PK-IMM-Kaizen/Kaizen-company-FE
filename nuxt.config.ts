import tailwindcss from "@tailwindcss/vite";

// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
    css: ['~/assets/css/main.css'],
    modules: ['@nuxtjs/supabase', '@nuxtjs/google-fonts', '@nuxt/icon'],
    googleFonts: {
        display: 'swap',
        prefetch: true,
        preconnect: true,
        preload: true,
        families: {
            'Plus Jakarta Sans': [400, 500, 600, 700, 800]
        }
    },
    supabase: {
        redirect: false
    },
    icon: {
        clientBundle: {
            icons: [
                'lucide:image',
                'lucide:calendar',
                'lucide:chevron-left',
                'lucide:chevron-right',
                'lucide:instagram',
                'lucide:mail',
                'mdi:whatsapp'
            ]
        }
    },
    vite: {
        plugins: [
            tailwindcss(),
        ],
        server: {
            allowedHosts: ['roaming-filler-stole.ngrok-free.dev']
        },
    },
})

