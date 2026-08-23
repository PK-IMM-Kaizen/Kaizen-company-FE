<script setup lang="ts">
const stats = [
  { label: 'Anggota Aktif', value: '80+' },
  { label: 'Bidang', value: '10' },
  { label: 'Tahun Berdiri', value: '2015' },
  { label: 'Alumni', value: '100+' },
]

const divisionsPreview = [
  {
    id: 1,
    name: 'Organisasi (ORGOM)',
    photo: ''
  },
  {
    id: 2,
    name: 'Kaderisasi (KADER)',
    photo: ''
  },
  {
    id: 3,
    name: 'Hikmah & Advokasi (HIKMAH)',
    photo: ''
  },
  {
    id: 4,
    name: 'Riset & Keilmuan (RPK)',
    photo: ''
  }
]

const latestNews = [
  {
    id: 1,
    title: 'Lorem Ipsum Dolor Sit Amet Consectetur Adipiscing Elit',
    excerpt: 'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco.',
    category: 'Kategori 1',
    publishDate: '12 Agt 2026',
    cover: ''
  },
  {
    id: 2,
    title: 'Duis Aute Irure Dolor In Reprehenderit In Voluptate',
    excerpt: 'Velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident.',
    category: 'Kategori 2',
    publishDate: '15 Agt 2026',
    cover: ''
  },
  {
    id: 3,
    title: 'Excepteur Sint Occaecat Cupidatat Non Proident Sunt In Culpa',
    excerpt: 'Qui officia deserunt mollit anim id est laborum. Curabitur pretium tincidunt lacus.',
    category: 'Kategori 3',
    publishDate: '18 Agt 2026',
    cover: ''
  }
]

const featuredProducts = [
  {
    id: 1,
    name: 'Lorem Ipsum Dolor Sit Amet',
    category: 'Kategori Lorem',
    price: 75000,
    image: ''
  },
  {
    id: 2,
    name: 'Consectetur Adipiscing Elit',
    category: 'Kategori Ipsum',
    price: 120000,
    image: ''
  },
  {
    id: 3,
    name: 'Sed Do Eiusmod Tempor',
    category: 'Kategori Dolor',
    price: 50000,
    image: ''
  },
  {
    id: 4,
    name: 'Incididunt Ut Labore Et Dolore',
    category: 'Kategori Amet',
    price: 250000,
    image: ''
  }
]

const alumniData = [
  {
    id: 1,
    name: 'Lorem Ipsum, S.T.',
    batch: '2018',
    achievement: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
    role: 'PENGUSAHA',
    photo: ''
  },
  {
    id: 2,
    name: 'Dolor Sit Amet, S.E.',
    batch: '2019',
    achievement: 'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo.',
    role: 'AKADEMISI',
    photo: ''
  },
  {
    id: 3,
    name: 'Consectetur Adipiscing, S.H.',
    batch: '2016',
    achievement: 'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.',
    role: 'BIROKRAT',
    photo: ''
  },
  {
    id: 4,
    name: 'Elit Eiusmod, S.Kom.',
    batch: '2020',
    achievement: 'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est.',
    role: 'PROFESIONAL',
    photo: ''
  }
]
</script>

<template>
  <div class="bg-[var(--background)]">
    <section class="relative overflow-hidden min-h-[90vh] flex items-center justify-center text-center">
      <div
          class="absolute inset-0 bg-cover bg-center"
          style="background-image: url('https://suaraaisyiyah.id/wp-content/uploads/2024/12/IMG-20241206-WA0050-1140x694.jpg');"
      ></div>

      <div class="absolute inset-0 bg-black/60"></div>

      <div class="absolute inset-x-0 bottom-0 h-32 md:h-48 bg-gradient-to-t from-[var(--background)] to-transparent"></div>

      <div class="absolute left-0 top-0 bottom-0 w-1 bg-gradient-to-b from-transparent via-[var(--accent)] to-transparent opacity-50"></div>
      <div class="absolute right-0 top-0 bottom-0 w-1 bg-gradient-to-b from-transparent via-primary-brand to-transparent opacity-50"></div>

      <div class="relative z-10 max-w-4xl mx-auto px-4 sm:px-6 py-20 flex flex-col items-center mt-10">
        <div class="flex items-center justify-center gap-4 mb-4 w-full">
          <div class="hidden sm:block h-[2px] w-12 bg-[var(--accent)]"></div>
          <span class="text-xs sm:text-sm font-bold tracking-[0.2em] uppercase text-white/90 font-display">
            Pimpinan Komisariat
          </span>
          <div class="hidden sm:block h-[2px] w-12 bg-[var(--accent)]"></div>
        </div>

        <h1 class="text-6xl sm:text-7xl md:text-8xl font-black text-white leading-none mb-6 font-display drop-shadow-xl tracking-tight">
          IMM<br class="sm:hidden" /> <span class="text-[var(--accent)]">KAIZEN</span>
        </h1>

        <p class="text-base sm:text-lg md:text-xl leading-relaxed mb-10 text-gray-200 font-sans max-w-2xl drop-shadow-md">
          Platform digital resmi Komisariat Kaizen. Bergerak bersama dalam ilmu, iman, dan amal nyata untuk masyarakat.
        </p>

        <div class="flex flex-wrap justify-center gap-4">
          <NuxtLink
              to="/profile"
              class="px-8 py-3.5 rounded-lg bg-[var(--accent)] text-white font-bold text-sm hover:bg-orange-600 transition-all shadow-[0_0_20px_rgba(224,123,26,0.3)] font-display"
          >
            Profil Organisasi
          </NuxtLink>
          <NuxtLink
              to="/news"
              class="px-8 py-3.5 rounded-lg border border-white/40 text-white bg-white/5 backdrop-blur-sm font-semibold text-sm hover:bg-white/20 hover:border-white transition-all font-display"
          >
            Lihat Berita
          </NuxtLink>
        </div>

        <div class="flex flex-wrap justify-center gap-10 sm:gap-16 mt-16 pt-8 border-t border-white/20 w-full max-w-3xl">
          <div v-for="s in stats" :key="s.label" class="text-center">
            <div class="text-3xl font-black text-white font-display drop-shadow-md">
              {{ s.value }}
            </div>
            <div class="text-xs sm:text-sm mt-1 text-gray-300 font-sans font-medium uppercase tracking-wider">
              {{ s.label }}
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="py-20 bg-[var(--background)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">

          <div>
            <div class="text-xs font-bold uppercase tracking-widest mb-3 text-primary-brand font-display">
              Tentang Kami
            </div>
            <h2 class="text-3xl font-black mb-5 font-display text-[var(--text-primary)]">
              Komisariat Kaizen,<br />Melahirkan Pemimpin Masa Depan
            </h2>
            <p class="text-sm leading-relaxed mb-4 text-[var(--text-secondary)] font-sans">
              Lorem ipsum dolor sit amet, consectetur adipisicing elit. Ab ad asperiores aspernatur delectus eaque earum magni, molestias obcaecati odit placeat quo recusandae similique soluta tempora tenetur ullam unde vero vitae.
            </p>
            <p class="text-sm leading-relaxed mb-6 text-[var(--text-secondary)] font-sans">
              Dengan semangat <em>Kaizen</em> — perbaikan terus-menerus — kami mendorong setiap anggota untuk terus berkembang, berinovasi, dan memberikan kontribusi terbaik.
            </p>
            <NuxtLink
                to="/profile"
                class="inline-block px-6 py-3 bg-primary-brand text-white text-sm font-semibold rounded-lg hover:bg-red-800 transition-colors font-display shadow-md"
            >
              Selengkapnya →
            </NuxtLink>
          </div>

          <div class="grid grid-cols-2 gap-4">
            <NuxtLink
                v-for="div in divisionsPreview"
                :key="div.id"
                to="/division"
                class="rounded-xl overflow-hidden relative group aspect-[4/3] bg-[var(--surface)] shadow-sm border border-[var(--border)] block"
            >
              <img
                  v-if="div.photo"
                  :src="div.photo"
                  :alt="div.name"
                  class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110"
              />
              <ImageFallback
                  v-else
                  text="Foto"
                  class="w-full h-full"
              />

              <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent pointer-events-none"></div>

              <div class="absolute bottom-3 left-4 right-4 pointer-events-none">
                <p class="text-white text-sm font-bold leading-tight font-display drop-shadow-md">
                  {{ div?.name?.split('(')[0]?.trim() }}
                </p>
              </div>
            </NuxtLink>
          </div>

        </div>
      </div>
    </section>

    <section class="py-20 bg-[var(--surface)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="flex items-end justify-between mb-10">
          <div>
            <div class="text-xs font-bold uppercase tracking-widest mb-2 text-primary-brand font-display">
              Kabar Terkini
            </div>
            <h2 class="text-2xl font-black font-display text-[var(--text-primary)]">
              Berita & Dokumentasi
            </h2>
          </div>
          <NuxtLink
              to="/news"
              class="hidden sm:inline-flex px-5 py-2.5 border border-primary-brand text-primary-brand text-xs font-semibold rounded-lg hover:bg-primary-brand/5 transition-colors font-display"
          >
            Semua Berita →
          </NuxtLink>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <article
              v-for="item in latestNews"
              :key="item.id"
              @click="navigateTo(`/news/${item.id}`)"
              class="bg-[var(--background)] rounded-xl overflow-hidden cursor-pointer group border border-[var(--border)] transition-all hover:shadow-lg hover:-translate-y-1 flex flex-col"
          >
            <div class="overflow-hidden aspect-video bg-[var(--surface)] relative shrink-0">
              <img
                  v-if="item.cover"
                  :src="item.cover"
                  :alt="item.title"
                  class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105"
              />
              <ImageFallback
                  v-else
                  text="Belum ada foto berita"
                  class="w-full h-full"
              />

              <div class="absolute top-3 left-3 bg-white/90 backdrop-blur-sm px-3 py-1 rounded-md shadow-sm z-10">
            <span class="text-[10px] font-bold uppercase tracking-wide text-primary-brand font-display">
              {{ item.category }}
            </span>
              </div>
            </div>

            <div class="p-5 flex-1 flex flex-col">
              <div class="flex items-center gap-2 mb-3">
                <Icon name="lucide:calendar" class="w-3.5 h-3.5 text-[var(--text-secondary)]" />
                <span class="text-xs text-[var(--text-secondary)] font-sans">{{ item.publishDate }}</span>
              </div>
              <h3 class="font-bold text-[15px] leading-snug mb-2 line-clamp-2 font-display text-[var(--text-primary)] group-hover:text-primary-brand transition-colors">
                {{ item.title }}
              </h3>
              <p class="text-sm leading-relaxed line-clamp-2 text-[var(--text-secondary)] font-sans mt-auto">
                {{ item.excerpt }}
              </p>
            </div>
          </article>
        </div>

        <div class="sm:hidden mt-8 mb-4">
          <NuxtLink
              to="/news"
              class="block text-center py-3 border border-primary-brand text-primary-brand text-sm font-semibold rounded-lg font-display"
          >
            Semua Berita →
          </NuxtLink>
        </div>

        <div class="mt-12 flex items-center justify-center gap-2 font-sans">
          <button class="w-10 h-10 flex items-center justify-center rounded-lg border border-[var(--border)] text-[var(--text-secondary)] hover:bg-[var(--surface)] hover:text-primary-brand transition-colors disabled:opacity-50 disabled:cursor-not-allowed" disabled>
            <Icon name="lucide:chevron-left" class="w-5 h-5" />
          </button>

          <button class="w-10 h-10 flex items-center justify-center rounded-lg bg-primary-brand text-white font-bold text-sm shadow-md">
            1
          </button>

          <button class="w-10 h-10 flex items-center justify-center rounded-lg border border-[var(--border)] text-[var(--text-primary)] hover:bg-[var(--surface)] font-bold text-sm transition-colors">
            2
          </button>
          <button class="w-10 h-10 flex items-center justify-center rounded-lg border border-[var(--border)] text-[var(--text-primary)] hover:bg-[var(--surface)] font-bold text-sm transition-colors">
            3
          </button>

          <span class="px-2 text-[var(--text-secondary)]">...</span>

          <button class="w-10 h-10 flex items-center justify-center rounded-lg border border-[var(--border)] text-[var(--text-primary)] hover:bg-[var(--surface)] font-bold text-sm transition-colors">
            10
          </button>

          <button class="w-10 h-10 flex items-center justify-center rounded-lg border border-[var(--border)] text-[var(--text-secondary)] hover:bg-[var(--surface)] hover:text-primary-brand transition-colors">
            <Icon name="lucide:chevron-right" class="w-5 h-5" />
          </button>
        </div>

      </div>
    </section>

    <section class="py-20 bg-[var(--background)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="flex items-end justify-between mb-10">
          <div>
            <div class="text-xs font-bold uppercase tracking-widest mb-2 text-primary-brand font-display">
              Produk Kami
            </div>
            <h2 class="text-2xl font-black font-display text-[var(--text-primary)]">
              Ekowir — Katalog
            </h2>
          </div>
          <NuxtLink
              to="/ekowir"
              class="hidden sm:inline-flex px-5 py-2.5 border border-primary-brand text-primary-brand text-xs font-semibold rounded-lg hover:bg-primary-brand/5 transition-colors font-display"
          >
            Lihat Semua →
          </NuxtLink>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-5">
          <div
              v-for="product in featuredProducts"
              :key="product.id"
              @click="navigateTo('/ekowir')"
              class="rounded-xl overflow-hidden group cursor-pointer border border-[var(--border)] bg-[var(--background)] transition-all hover:shadow-lg flex flex-col"
          >
            <div class="overflow-hidden aspect-square bg-[var(--surface)] p-2 shrink-0">
              <img
                  v-if="product.image"
                  :src="product.image"
                  :alt="product.name"
                  class="w-full h-full object-cover rounded-lg transition-transform duration-500 group-hover:scale-105"
              />
              <ImageFallback
                  v-else
                  text="Foto produk"
                  class="w-full h-full rounded-lg"
              />
            </div>

            <div class="p-4 flex flex-col flex-1">
              <p class="text-[10px] uppercase tracking-wider text-[var(--text-secondary)] mb-1 font-display font-semibold">
                {{ product.category }}
              </p>
              <h4 class="font-bold text-sm leading-snug mb-2 line-clamp-2 font-display text-[var(--text-primary)]">
                {{ product.name }}
              </h4>
              <p class="font-black text-sm text-primary-brand font-display mt-auto">
                Rp {{ product?.price?.toLocaleString('id-ID') }}
              </p>
            </div>
          </div>
        </div>

        <div class="sm:hidden mt-8">
          <NuxtLink
              to="/ekowir"
              class="block text-center py-3 border border-primary-brand text-primary-brand text-sm font-semibold rounded-lg font-display"
          >
            Lihat Semua →
          </NuxtLink>
        </div>
      </div>
    </section>

    <section class="py-20 bg-[var(--surface)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="flex items-end justify-between mb-10">
          <div>
            <div class="text-xs font-bold uppercase tracking-widest mb-2 text-primary-brand font-display">
              Mereka yang Menginspirasi
            </div>
            <h2 class="text-2xl font-black font-display text-[var(--text-primary)]">
              Alumni Inspiratif
            </h2>
          </div>
          <NuxtLink
              to="/alumni"
              class="hidden sm:inline-flex px-5 py-2.5 border border-primary-brand text-primary-brand text-xs font-semibold rounded-lg hover:bg-primary-brand/5 transition-colors font-display"
          >
            Semua Alumni →
          </NuxtLink>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
          <div
              v-for="a in alumniData"
              :key="a.id"
              class="bg-[var(--background)] rounded-xl p-6 text-center border border-[var(--border)] transition-shadow hover:shadow-md flex flex-col"
          >
            <div class="relative w-20 h-20 mx-auto mb-4 rounded-full border-4 border-[var(--surface)] shadow-sm overflow-hidden bg-[var(--surface)] shrink-0">
              <img
                  v-if="a.photo"
                  :src="a.photo"
                  :alt="a.name"
                  class="w-full h-full object-cover"
              />
              <ImageFallback
                  v-else
                  text="Foto"
                  class="w-full h-full scale-110"
              />
            </div>

            <h4 class="font-bold text-[15px] mb-1 font-display text-[var(--text-primary)]">
              {{ a.name }}
            </h4>

            <p class="text-[11px] mb-2 text-primary-brand font-bold uppercase tracking-wider font-display">
              Angkatan {{ a.batch }}
            </p>

            <p class="text-xs leading-relaxed mb-4 line-clamp-3 text-[var(--text-secondary)] font-sans flex-1">
              {{ a.achievement }}
            </p>

            <div class="mt-auto">
          <span class="inline-block text-[10px] px-3 py-1 rounded-full bg-primary-brand/10 text-primary-brand font-bold font-display">
            {{ a.role }}
          </span>
            </div>
          </div>
        </div>

        <div class="sm:hidden mt-8">
          <NuxtLink
              to="/alumni"
              class="block text-center py-3 border border-primary-brand text-primary-brand text-sm font-semibold rounded-lg font-display"
          >
            Semua Alumni →
          </NuxtLink>
        </div>
      </div>
    </section>

    <section class="py-24 bg-primary-brand relative overflow-hidden">
      <div class="absolute -top-24 -right-24 w-64 h-64 bg-white opacity-5 rounded-full blur-3xl"></div>
      <div class="absolute -bottom-24 -left-24 w-64 h-64 bg-black opacity-10 rounded-full blur-3xl"></div>

      <div class="relative z-10 max-w-3xl mx-auto px-4 sm:px-6 text-center">
        <h2 class="text-3xl sm:text-4xl font-black text-white mb-6 font-display drop-shadow-md">
          Ingin Tahu Lebih Lanjut tentang IMM Kaizen?
        </h2>
        <p class="text-base sm:text-lg mb-10 text-white/90 font-sans font-medium">
          Pelajari struktur organisasi, kepengurusan, dan berbagai program unggulan kami.
        </p>
        <div class="flex flex-wrap justify-center gap-4">
          <NuxtLink
              to="/management"
              class="px-8 py-3.5 rounded-lg bg-white text-primary-brand font-bold text-sm hover:bg-gray-100 transition-colors shadow-lg font-display"
          >
            Lihat Kepengurusan
          </NuxtLink>
          <NuxtLink
              to="/contact"
              class="px-8 py-3.5 rounded-lg border border-white/60 text-white font-semibold text-sm hover:bg-white/10 transition-colors font-display"
          >
            Hubungi Kami
          </NuxtLink>
        </div>
      </div>
    </section>
  </div>
</template>
