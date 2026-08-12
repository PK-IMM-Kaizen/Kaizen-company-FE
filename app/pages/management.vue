<script setup lang="ts">
import { computed } from 'vue'

const divisionOrder = [
  'Pengurus Inti',
  'Bidang Organisasi',
  'Bidang Perkaderan',
  'Bidang Riset Pengembangan Keilmuan',
  'Bidang Hikmah Politik Kebijakan Publik',
  'Bidang Tabligh',
  'Bidang Ekonomi Kewirausahaan',
  'Bidang Sosial Pemberdayaan Masyarakat',
  'Bidang Immawati',
  'Bidang Seni Budaya & Olahraga',
  'Bidang Media & Komunikasi',
]

const managementData = [
  { id: 1, name: 'Lorem Ipsum, S.T.', position: 'Ketua Umum', division: 'Pengurus Inti', photo: '' },
  { id: 2, name: 'Dolor Sit Amet, S.H.', position: 'Sekretaris Umum', division: 'Pengurus Inti', photo: '' },
  { id: 3, name: 'Consectetur Elit, S.E.', position: 'Bendahara Umum', division: 'Pengurus Inti', photo: '' },

  { id: 10, name: 'Ahmad Dahlan', position: 'Ketua Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 11, name: 'Siti Walidah', position: 'Sekretaris Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 12, name: 'Anggota Org 1', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 13, name: 'Anggota Org 2', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 14, name: 'Anggota Org 3', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 15, name: 'Anggota Org 4', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },

  { id: 20, name: 'Fajar Nugroho', position: 'Ketua Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 21, name: 'Rina Melati', position: 'Sekretaris Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 22, name: 'Anggota Kader 1', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 23, name: 'Anggota Kader 2', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 24, name: 'Anggota Kader 3', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 25, name: 'Anggota Kader 4', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },

  { id: 30, name: 'Budi Santoso', position: 'Ketua Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 31, name: 'Dewi Lestari', position: 'Sekretaris Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 32, name: 'Anggota RPK 1', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 33, name: 'Anggota RPK 2', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 34, name: 'Anggota RPK 3', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 35, name: 'Anggota RPK 4', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },

  { id: 40, name: 'Hasan Al Banna', position: 'Ketua Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 41, name: 'Nur Hidayah', position: 'Sekretaris Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 42, name: 'Anggota HPKP 1', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 43, name: 'Anggota HPKP 2', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 44, name: 'Anggota HPKP 3', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 45, name: 'Anggota HPKP 4', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },

  { id: 50, name: 'Muhammad Ali', position: 'Ketua Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 51, name: 'Khadijah Rizky', position: 'Sekretaris Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 52, name: 'Anggota Tabligh 1', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 53, name: 'Anggota Tabligh 2', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 54, name: 'Anggota Tabligh 3', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 55, name: 'Anggota Tabligh 4', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },

  { id: 60, name: 'Rizky Pratama', position: 'Ketua Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 61, name: 'Anisa Rahma', position: 'Sekretaris Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 62, name: 'Anggota Ekowir 1', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 63, name: 'Anggota Ekowir 2', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 64, name: 'Anggota Ekowir 3', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 65, name: 'Anggota Ekowir 4', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },

  { id: 70, name: 'Farhan Azhar', position: 'Ketua Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 71, name: 'Nabila Putri', position: 'Sekretaris Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 72, name: 'Anggota SPM 1', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 73, name: 'Anggota SPM 2', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 74, name: 'Anggota SPM 3', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 75, name: 'Anggota SPM 4', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },

  { id: 80, name: 'Aisyah Humaira', position: 'Ketua Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 81, name: 'Fatimah Zahra', position: 'Sekretaris Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 82, name: 'Anggota Immawati 1', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 83, name: 'Anggota Immawati 2', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 84, name: 'Anggota Immawati 3', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 85, name: 'Anggota Immawati 4', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },

  { id: 90, name: 'Bayu Nusantara', position: 'Ketua Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 91, name: 'Dina Kusuma', position: 'Sekretaris Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 92, name: 'Anggota SBO 1', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 93, name: 'Anggota SBO 2', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 94, name: 'Anggota SBO 3', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 95, name: 'Anggota SBO 4', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },

  { id: 100, name: 'Genta Ramadhan', position: 'Ketua Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 101, name: 'Salsa Bila', position: 'Sekretaris Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 102, name: 'Anggota Medkom 1', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 103, name: 'Anggota Medkom 2', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 104, name: 'Anggota Medkom 3', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 105, name: 'Anggota Medkom 4', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
]

const groupedManagement = computed(() => {
  const grouped: Record<string, typeof managementData> = {}

  managementData.forEach(m => {
    if (!grouped[m.division]) {
      grouped[m.division] = []
    }
    grouped[m.division].push(m)
  })

  return grouped
})
</script>

<template>
  <div class="bg-[var(--background)] min-h-screen">
    <div class="py-14 bg-primary-brand text-white">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/80 font-display">
          Periode 2024–2025
        </div>
        <h1 class="text-3xl font-black text-white font-display">
          Struktur Kepengurusan
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16 space-y-16">
      <template v-for="divName in divisionOrder" :key="divName">
        <div v-if="groupedManagement[divName]">

          <div class="flex items-center gap-3 mb-8 border-b border-[var(--border)] pb-4">
            <div class="w-1.5 h-6 rounded bg-primary-brand"></div>
            <h2 class="text-xl font-black font-display text-[var(--text-primary)]">
              {{ divName }}
            </h2>
          </div>

          <div
              class="grid gap-6"
              :class="divName === 'Pengurus Inti'
                ? 'grid-cols-1 sm:grid-cols-3 max-w-3xl mx-auto'
                : 'grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6'"
          >
            <div
                v-for="m in (groupedManagement[divName] ?? [])"
                :key="m.id"
                class="text-center group bg-[var(--surface)] p-4 rounded-xl border border-[var(--border)] transition-all hover:shadow-md flex flex-col items-center"
            >
              <div class="relative w-20 h-20 mb-3 rounded-full overflow-hidden border-2 border-[var(--border)] bg-[var(--background)] shrink-0 shadow-sm">
                <img
                    v-if="m.photo"
                    :src="m.photo"
                    :alt="m.name"
                    class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105"
                />
                <ImageFallback
                    v-else
                    text="Foto"
                    class="w-full h-full scale-110"
                />
              </div>

              <h3 class="font-bold text-xs leading-snug mb-1 font-display text-[var(--text-primary)] line-clamp-2">
                {{ m.name }}
              </h3>
              <p class="text-[11px] text-primary-brand font-semibold font-display mt-auto">
                {{ m.position }}
              </p>
            </div>
          </div>

        </div>
      </template>
    </div>
  </div>
</template>