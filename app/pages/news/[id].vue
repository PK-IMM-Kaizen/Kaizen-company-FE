<script setup lang="ts">
import { computed } from 'vue'
import { useRoute, navigateTo } from '#app'

const route = useRoute()

const newsData = [
  {
    id: 1,
    title: 'Pelantikan Pengurus IMM Kaizen Periode 2026-2027 Sukses Gelar',
    content: 'Acara pelantikan berlangsung khidmat dihadiri oleh seluruh pimpinan dan alumni lintas angkatan.\n\nDalam sambutannya, ketua umum yang baru menyampaikan visi misi untuk membawa IMM Kaizen lebih progresif dan berdaya saing di era digital.\n\nTurut hadir pula jajaran rektorat yang memberikan pesan agar mahasiswa tetap menyeimbangkan antara akademik dan organisasi.',
    category: 'Organisasi',
    status: 'published',
    date: '08 Agt 2026',
    publishDate: '10 Agt 2026',
    cover: 'https://images.unsplash.com/photo-1511578314322-379afb476865?q=80&w=800&auto=format&fit=crop',
    gallery: [
      'https://images.unsplash.com/photo-1523580494863-6f3031224c94?q=80&w=400&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1540575467063-178a50c2df87?q=80&w=400&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1515187029135-18ee286d815b?q=80&w=400&auto=format&fit=crop'
    ]
  },
  {
    id: 2,
    title: 'Kajian Rutin Keilmuan: Membedah Pemikiran Modern Intelektual',
    content: 'Diskusi interaktif seputar kontribusi gerakan mahasiswa Islam di era digital.\n\nKajian ini menghadirkan pemantik dari kalangan akademisi yang memberikan perspektif baru tentang literasi digital dan etika berpendapat.',
    category: 'Organisasi',
    status: 'published',
    date: '03 Agt 2026',
    publishDate: '05 Agt 2026',
    cover: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?q=80&w=800&auto=format&fit=crop',
    gallery: []
  },
  {
    id: 3,
    title: 'Aksi Sosial IMM Kaizen Peduli Lingkungan & Masyarakat',
    content: 'Penyaluran bantuan dan penanaman pohon bersama warga lokal sebagai wujud kemanusiaan.\n\nSebanyak 500 bibit pohon telah ditanam di area kritis bantaran sungai.',
    category: 'Sosial',
    status: 'published',
    date: '25 Jul 2026',
    publishDate: '28 Jul 2026',
    cover: 'https://images.unsplash.com/photo-1559027615-cd4628902d4a?q=80&w=800&auto=format&fit=crop',
    gallery: []
  }
]

const newsId = computed(() => Number(route.params.id))

const item = computed(() => newsData.find(n => n.id === newsId.value))

const formattedContent = computed(() => {
  return item.value?.content.split('\n\n') || []
})

const related = computed(() => {
  return newsData
      .filter(n => n.id !== newsId.value && n.status === 'published')
      .slice(0, 3)
})
</script>

<template>
  <div>
    <div v-if="!item" class="max-w-3xl mx-auto px-4 py-20 text-center">
      <p class="text-[#888]">Berita tidak ditemukan.</p>
      <button
          @click="navigateTo('/news')"
          class="mt-4 px-6 py-2 bg-[#C8102E] text-white rounded font-semibold font-['Montserrat',sans-serif] hover:bg-red-700 transition-colors"
      >
        ← Kembali
      </button>
    </div>

    <div v-else>
      <div class="max-w-4xl mx-auto px-4 sm:px-6 py-5">
        <div class="flex items-center gap-2 text-xs text-[#888] font-['Montserrat',sans-serif]">
          <button @click="navigateTo('/public')" class="hover:underline">Beranda</button>
          <span>/</span>
          <button @click="navigateTo('/news')" class="hover:underline">Berita</button>
          <span>/</span>
          <span class="line-clamp-1 text-[#333]">{{ item.title }}</span>
        </div>
      </div>

      <article class="max-w-4xl mx-auto px-4 sm:px-6 pb-16">
        <div class="flex items-center gap-3 mb-4">
          <span class="text-xs font-bold uppercase tracking-wide text-[#C8102E] font-['Montserrat',sans-serif]">
            {{ item.category }}
          </span>
          <span class="text-[#ddd]">·</span>
          <span class="text-xs text-[#888]">Kegiatan: {{ item.date }}</span>
          <span class="text-[#ddd]">·</span>
          <span class="text-xs text-[#888]">Publikasi: {{ item.publishDate }}</span>
        </div>

        <h1 class="text-2xl sm:text-3xl font-black mb-6 leading-tight font-['Montserrat',sans-serif]">
          {{ item.title }}
        </h1>

        <div class="rounded overflow-hidden mb-8 aspect-video bg-[#eee]">
          <img :src="item.cover" :alt="item.title" class="w-full h-full object-cover" />
        </div>

        <div class="prose-custom max-w-none mb-10">
          <p
              v-for="(para, i) in formattedContent"
              :key="i"
              class="text-sm leading-relaxed mb-4 text-[#333]"
          >
            {{ para }}
          </p>
        </div>

        <div v-if="item.gallery && item.gallery.length > 0" class="mb-10">
          <h3 class="font-black text-sm mb-4 font-['Montserrat',sans-serif]">
            Galeri Dokumentasi
          </h3>
          <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
            <div
                v-for="(src, i) in item.gallery"
                :key="i"
                class="rounded overflow-hidden aspect-[4/3] bg-[#eee]"
            >
              <img :src="src" :alt="`Gallery ${i + 1}`" class="w-full h-full object-cover" />
            </div>
          </div>
        </div>

        <button
            @click="navigateTo('/news')"
            class="px-6 py-2 border border-[#C8102E] text-[#C8102E] rounded font-semibold font-['Montserrat',sans-serif] hover:bg-[#C8102E] hover:text-white transition-colors"
        >
          ← Kembali ke Berita
        </button>
      </article>

      <div v-if="related.length > 0" class="py-12 bg-[#F7F6F5] border-t border-[#E0DEDC]">
        <div class="max-w-4xl mx-auto px-4 sm:px-6">
          <h3 class="font-black text-sm mb-6 font-['Montserrat',sans-serif]">Berita Lainnya</h3>
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-5">
            <article
                v-for="r in related"
                :key="r.id"
                @click="navigateTo(`/news/${r.id}`)"
                class="bg-white rounded overflow-hidden cursor-pointer group border border-[#E0DEDC] transition-shadow hover:shadow-md"
            >
              <div class="overflow-hidden aspect-video bg-[#eee]">
                <img :src="r.cover" :alt="r.title" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105" />
              </div>
              <div class="p-4">
                <span class="text-xs font-bold text-[#C8102E] font-['Montserrat',sans-serif]">
                  {{ r.category }}
                </span>
                <h4 class="font-bold text-xs mt-1 leading-snug font-['Montserrat',sans-serif]">
                  {{ r.title }}
                </h4>
              </div>
            </article>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>


