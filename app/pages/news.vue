<script setup lang="ts">
import { ref, computed } from 'vue'

const categories = ['Semua', 'Organisasi', 'Ekowir', 'Medkom', 'Sosial']

const activeCategory = ref('Semua')
const search = ref('')

const newsData = [
  {
    id: 1,
    title: 'Pelantikan Pengurus IMM Kaizen Periode 2026-2027 Sukses Gelar',
    excerpt: 'Acara pelantikan berlangsung khidmat dihadiri oleh seluruh pimpinan dan alumni lintas angkatan.',
    category: 'Organisasi',
    status: 'published',
    publishDate: '10 Agt 2026',
  },
  {
    id: 2,
    title: 'Kajian Rutin Keilmuan: Membedah Pemikiran Modern Intelektual',
    excerpt: 'Diskusi interaktif seputar kontribusi gerakan mahasiswa Islam di era digital.',
    category: 'Organisasi',
    status: 'published',
    publishDate: '05 Agt 2026',
  },
  {
    id: 3,
    title: 'Aksi Sosial IMM Kaizen Peduli Lingkungan & Masyarakat',
    excerpt: 'Penyaluran bantuan dan penanaman pohon bersama warga lokal sebagai wujud kemanusiaan.',
    category: 'Sosial',
    status: 'published',
    publishDate: '28 Jul 2026',
  },
  {
    id: 4,
    title: 'Pelatihan Desain & Media Kreatif Bidang Medkom',
    excerpt: 'Mengasah keterampilan jurnalistik dan visual branding untuk kader IMM Kaizen.',
    category: 'Medkom',
    status: 'published',
    publishDate: '15 Jul 2026',
  },
  {
    id: 5,
    title: 'Bazaar Ekowir: Menumbuhkan Jiwa Entrepreneurship Kader',
    excerpt: 'Pengembangan produk kreatif lokal hasil karya bidang kewirausahaan.',
    category: 'Ekowir',
    status: 'published',
    publishDate: '01 Jul 2026',
  }
]

const publishedNews = computed(() => newsData.filter(n => n.status === 'published'))

const filteredNews = computed(() => {
  return publishedNews.value.filter(n => {
    const matchCat = activeCategory.value === 'Semua' || n.category === activeCategory.value
    const query = search.value.toLowerCase()
    const matchSearch =
        n.title.toLowerCase().includes(query) ||
        n.excerpt.toLowerCase().includes(query)

    return matchCat && matchSearch
  })
})
</script>

<template>
  <div>
    <div class="py-14 bg-[#C8102E]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/60 font-['Montserrat',sans-serif]">
          Informasi Terkini
        </div>
        <h1 class="text-3xl font-black text-white font-['Montserrat',sans-serif]">
          Berita & Dokumentasi
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-12">
      <div class="flex flex-col sm:flex-row gap-4 mb-10">
        <div class="flex gap-2 flex-wrap">
          <button
              v-for="cat in categories"
              :key="cat"
              @click="activeCategory = cat"
              class="text-xs px-4 py-1.5 rounded-full font-semibold transition-all font-['Montserrat',sans-serif]"
              :class="
              activeCategory === cat
                ? 'bg-[#C8102E] text-white border border-[#C8102E]'
                : 'bg-[#F0EFEE] text-[#555] border border-transparent hover:bg-gray-200'
            "
          >
            {{ cat }}
          </button>
        </div>

        <div class="sm:ml-auto">
          <input
              v-model="search"
              type="text"
              placeholder="Cari berita..."
              class="text-sm px-3 py-2 border border-[#E0DEDC] rounded w-full sm:w-[220px] focus:outline-none focus:border-[#C8102E]"
          />
        </div>
      </div>

      <div v-if="filteredNews.length === 0" class="text-center py-20">
        <p class="text-2xl mb-2">📰</p>
        <p class="text-sm text-[#888]">Tidak ada berita yang ditemukan.</p>
      </div>

      <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <article
            v-for="item in filteredNews"
            :key="item.id"
            @click="navigateTo(`/news/${item.id}`)"
            class="bg-white rounded overflow-hidden cursor-pointer group border border-[#E0DEDC] transition-shadow hover:shadow-md"
        >
          <div class="overflow-hidden aspect-video bg-[#eee]">
            <img
                v-if="item.cover"
                :src="item.cover"
                :alt="item.title"
                class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105"
            />
            <ImageFallback v-else text="Belum ada foto kegiatan" />
          </div>

          <div class="p-5">
            <div class="flex items-center gap-2 mb-3">
              <span class="text-xs font-bold uppercase tracking-wide text-[#C8102E] font-['Montserrat',sans-serif]">
                {{ item.category }}
              </span>
              <span class="text-[#ddd]">·</span>
              <span class="text-xs text-[#888]">{{ item.publishDate }}</span>
            </div>

            <h3 class="font-bold text-sm leading-snug mb-2 font-['Montserrat',sans-serif]">
              {{ item.title }}
            </h3>

            <p class="text-xs leading-relaxed line-clamp-3 text-[#666]">
              {{ item.excerpt }}
            </p>

            <div class="mt-4 pt-4 flex items-center border-t border-[#F0EFEE]">
              <span class="text-xs font-semibold text-[#C8102E] font-['Montserrat',sans-serif]">
                Baca Selengkapnya →
              </span>
            </div>
          </div>
        </article>
      </div>
    </div>
  </div>
</template>
