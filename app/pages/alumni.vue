<script setup lang="ts">
const alumniData = [
  {
    id: 1,
    name: 'Lorem Ipsum, S.T.',
    batch: '2018',
    role: 'Founder Edutech Startup',
    bio: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt.',
    achievement: 'Penghargaan Lorem Ipsum 2023',
    photo: '' // Kosongkan untuk memicu ImageFallback
  },
  {
    id: 2,
    name: 'Dolor Sit Amet, S.H.',
    batch: '2019',
    role: 'Peneliti Sosial Terapan',
    bio: 'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo.',
    achievement: 'Penerima Beasiswa LPDP',
    photo: ''
  },
  {
    id: 3,
    name: 'Consectetur Elit, S.Kom.',
    batch: '2017',
    role: 'Senior Software Engineer',
    bio: 'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat.',
    achievement: 'Speaker di Tech Conference Asia',
    photo: ''
  },
  {
    id: 4,
    name: 'Adipiscing Eiusmod, S.E.',
    batch: '2020',
    role: 'Aktivis Lingkungan Hidup',
    bio: 'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit.',
    achievement: 'Youth Environmental Leader Award',
    photo: ''
  }
]
</script>

<template>
  <div class="bg-[var(--background)] min-h-screen">
    <div class="py-14 bg-primary-brand">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/70 font-display">
          Mereka yang Menginspirasi
        </div>
        <h1 class="text-3xl font-black text-white font-display">
          Alumni Inspiratif
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="max-w-2xl mb-10">
        <p class="text-sm leading-relaxed text-[var(--text-secondary)] font-sans">
          IMM Kaizen bangga dengan alumni-alumni yang telah memberikan kontribusi nyata di berbagai bidang. Mereka adalah bukti bahwa kaderisasi yang baik melahirkan pemimpin-pemimpin berkualitas.
        </p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div
            v-for="a in alumniData"
            :key="a.id"
            class="rounded-xl overflow-hidden bg-[var(--surface)] border border-[var(--border)] flex transition-shadow hover:shadow-md"
        >
          <div class="flex-shrink-0 w-[120px] bg-[var(--background)] relative border-r border-[var(--border)]">
            <img
                v-if="a.photo"
                :src="a.photo"
                :alt="a.name"
                class="w-full h-full object-cover min-h-[160px]"
            />
            <ImageFallback
                v-else
                text="Foto"
                class="w-full h-full absolute inset-0"
            />
          </div>

          <div class="p-5 flex flex-col justify-center flex-1">
            <div class="flex items-center gap-2 mb-1">
              <span class="text-[10px] font-bold uppercase tracking-wider text-primary-brand font-display">
                Angkatan {{ a.batch }}
              </span>
            </div>
            <h3 class="font-black text-base mb-0.5 font-display text-[var(--text-primary)] leading-tight">
              {{ a.name }}
            </h3>
            <p class="text-xs font-semibold mb-2 text-[var(--text-secondary)] font-display">
              {{ a.role }}
            </p>
            <p class="text-[11px] leading-relaxed mb-3 text-[var(--text-secondary)] font-sans line-clamp-2">
              {{ a.bio }}
            </p>
            <div class="flex items-start gap-2 mt-auto pt-2 border-t border-[var(--border)]">
              <Icon name="lucide:award" class="w-4 h-4 text-yellow-500 shrink-0" />
              <p class="text-[11px] font-bold text-[var(--text-primary)] font-display leading-snug">
                {{ a.achievement }}
              </p>
            </div>
          </div>
        </div>
      </div>

      <div class="mt-16 p-8 sm:p-10 rounded-2xl text-center bg-primary-brand shadow-lg relative overflow-hidden">
        <div class="absolute top-0 right-0 -mt-10 -mr-10 w-40 h-40 bg-white opacity-5 rounded-full blur-2xl"></div>

        <div class="relative z-10">
          <div class="text-xs font-bold uppercase tracking-widest mb-3 text-white/80 font-display">
            Sinergi Tiada Henti
          </div>
          <h3 class="text-2xl font-black mb-4 font-display text-white">
            Kamu Alumni IMM Kaizen?<br class="hidden sm:block" /> Ingin Ditampilkan di Sini?
          </h3>
          <p class="text-sm mb-8 text-white/90 font-sans max-w-lg mx-auto leading-relaxed">
            Mari menginspirasi kader-kader muda! Hubungi pengurus aktif untuk mendaftarkan diri atau merekomendasikan kawan sejawat sebagai alumni inspiratif.
          </p>

          <NuxtLink
              to="/contact"
              class="inline-flex items-center gap-2 px-6 py-3 bg-white text-primary-brand text-sm font-bold rounded-lg hover:bg-gray-100 transition-colors shadow-sm font-display"
          >
            <Icon name="lucide:mail" class="w-4 h-4" />
            Hubungi Pengurus
          </NuxtLink>
        </div>
      </div>
    </div>
  </div>
</template>
