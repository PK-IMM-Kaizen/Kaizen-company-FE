<script setup lang="ts">
import { computed } from 'vue'

interface Member {
  id: number
  name: string
  position: string
  division: string
  photo: string
}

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

const managementData: Member[] = [
  { id: 1, name: 'Abdul Baari\' Al Fakhri', position: 'Ketua Umum', division: 'Pengurus Inti', photo: '' },
  { id: 2, name: 'Muhammad Zakky Arifina', position: 'Sekretaris Umum', division: 'Pengurus Inti', photo: '' },
  { id: 3, name: 'Muhammad Zidan Al Farezel', position: 'Bendahara Umum', division: 'Pengurus Inti', photo: '' },

  { id: 10, name: 'Rafa Alexyz Virginanda', position: 'Ketua Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 11, name: 'Rafi Ilham Syamsudin', position: 'Sekretaris Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 12, name: 'Zaenal Abidin', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 13, name: 'Muhammad Reno Setiawan', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 14, name: 'M Irfan Nur Ramadhan', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },
  { id: 15, name: 'Syarif Hidayatullah', position: 'Anggota Bidang', division: 'Bidang Organisasi', photo: '' },

  { id: 20, name: 'Nobel Danial Muhammad', position: 'Ketua Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 21, name: 'Abdullah Azzam Arif Firmansyah', position: 'Sekretaris Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 22, name: 'Maulidia Dliyaun N', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 23, name: 'Hamas Fatih Izzudin', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 24, name: 'Muqoffal Amin', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },
  { id: 25, name: 'M Ferdiyawan Listyanto', position: 'Anggota Bidang', division: 'Bidang Perkaderan', photo: '' },

  { id: 30, name: 'M Lutfi Zaka Firdaus', position: 'Ketua Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 31, name: 'Moh Faiz Haikal', position: 'Sekretaris Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 32, name: 'Febri Dimas Ferdiansyah', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 33, name: 'Mochammad Faiq Naabih', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 34, name: 'Zilvo Nada Haerina', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 35, name: 'Aram Valentino Arrifat', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },
  { id: 36, name: 'Bunga Faghiatuddiniyah', position: 'Anggota Bidang', division: 'Bidang Hikmah Politik Kebijakan Publik', photo: '' },

  { id: 40, name: 'Abidzar Dzakwan Sahudi', position: 'Ketua Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 41, name: 'Rifqah Nur Izzah', position: 'Sekretaris Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 42, name: 'Syafiih', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 43, name: 'Moh. Syahrul Gunawan', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 44, name: 'Moch Safar Adithia', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },
  { id: 45, name: 'Muhammad Herix', position: 'Anggota Bidang', division: 'Bidang Riset Pengembangan Keilmuan', photo: '' },

  { id: 50, name: 'Nafis Abdurrohim', position: 'Ketua Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 51, name: 'Muhammad Ilham Imami', position: 'Sekretaris Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 52, name: 'Bintang Fauharza Harfa A.', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 53, name: 'Muhammad Dafa Firdaus', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 54, name: 'Amiral Fuad Aziz', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 55, name: 'Cavan Ayubban Fawwas S.', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },
  { id: 56, name: 'Abdullah Khoirul Anam', position: 'Anggota Bidang', division: 'Bidang Tabligh', photo: '' },

  { id: 60, name: 'Galang Gumilar Aditama', position: 'Ketua Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 61, name: 'Adrian Saputra', position: 'Sekretaris Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 62, name: 'Dewangga Panca Arya Putra', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 63, name: 'Rafiq Dyas Finanda', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 64, name: 'Achmad Ridho Budi Setiawan', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 65, name: 'Denni Liem Tie', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 66, name: 'Prega Abdillah Zahrawaani', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },
  { id: 67, name: 'Muhammad Zuhair Rozani', position: 'Anggota Bidang', division: 'Bidang Sosial Pemberdayaan Masyarakat', photo: '' },

  { id: 70, name: 'Mella Zabrina Prihandini', position: 'Ketua Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 71, name: 'Rifqi Zein Mustofa', position: 'Sekretaris Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 72, name: 'Muhammad Riski Ramadhani', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 73, name: 'Nur Afifah Mua’zaroh', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },
  { id: 74, name: 'Farel Praditya Mulyanto', position: 'Anggota Bidang', division: 'Bidang Ekonomi Kewirausahaan', photo: '' },

  { id: 80, name: 'Naura Anna Amadea', position: 'Ketua Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 81, name: 'Agnes Putri Haryono', position: 'Sekretaris Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 82, name: 'Magesha Arifin Putri', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 83, name: 'Andien Lintang Mawarti', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 84, name: 'Maulidah Imroatus Sholehah', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 85, name: 'Yasmin Salim Syamlan', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },
  { id: 86, name: 'Aura Rizky Inayah Fadylah', position: 'Anggota Bidang', division: 'Bidang Immawati', photo: '' },

  { id: 90, name: 'Albany Raffa Assyakura', position: 'Ketua Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 91, name: 'Satrio', position: 'Sekretaris Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 92, name: 'Moch Reza Vahlevi', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 93, name: 'M Guntur Adit Islami', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 94, name: 'Achmad Fadhil Nuryanto', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },
  { id: 95, name: 'Dany Dhiya Ul Haq', position: 'Anggota Bidang', division: 'Bidang Seni Budaya & Olahraga', photo: '' },

  { id: 100, name: 'Ahmad Miqdad Al Wafa’', position: 'Ketua Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 101, name: 'Microsoft Wily Saktiawan', position: 'Sekretaris Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 102, name: 'Achmad Sulthan Albiansyah', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 103, name: 'Muhammad Hilal Hilmi', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 104, name: 'Anisa Aulia Mawardah', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 105, name: 'Ar Rayyan Daud Al Haqqani', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
  { id: 106, name: 'Ednar Ghiffary Zamretta', position: 'Anggota Bidang', division: 'Bidang Media & Komunikasi', photo: '' },
]

const groupedManagement = computed(() => {
  const grouped: Record<string, Member[]> = {}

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
    <div class="py-14 bg-[var(--primary)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/80 font-display">
          Periode 2026 – 2027
        </div>
        <h1 class="text-3xl font-black text-white font-display">
          Struktur Kepengurusan
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16 space-y-16">
      <template v-for="divName in divisionOrder" :key="divName">

        <div v-if="groupedManagement[divName] && groupedManagement[divName].length > 0">

          <div class="flex items-center gap-3 mb-8 border-b border-[var(--border)] pb-4">
            <div class="w-1.5 h-6 rounded bg-[var(--primary)]"></div>
            <h2 class="text-xl font-black font-display text-[var(--text-primary)]">
              {{ divName }}
            </h2>
          </div>

          <div
              class="grid gap-6"
              :class="divName === 'Pengurus Inti'
                ? 'grid-cols-1 sm:grid-cols-3 max-w-4xl mx-auto'
                : 'grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6'"
          >
            <div
                v-for="m in groupedManagement[divName]"
                :key="m.id"
                class="group flex flex-col items-center text-center bg-[var(--surface)] p-5 rounded-xl border border-[var(--border)] transition-all duration-300 hover:border-[var(--primary)] hover:shadow-md hover:-translate-y-1"
            >
              <div
                  class="relative mb-4 rounded-full overflow-hidden border-2 border-[var(--border)] bg-[var(--background)] shrink-0 shadow-sm transition-colors duration-300 group-hover:border-[var(--primary)]"
                  :class="divName === 'Pengurus Inti' ? 'w-24 h-24' : 'w-20 h-20'"
              >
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

              <h3
                  class="font-bold leading-snug mb-1 font-display text-[var(--text-primary)] line-clamp-2"
                  :class="divName === 'Pengurus Inti' ? 'text-sm' : 'text-xs'"
              >
                {{ m.name }}
              </h3>
              <p class="text-[11px] text-[var(--primary)] font-semibold font-display mt-auto uppercase tracking-wide">
                {{ m.position }}
              </p>
            </div>
          </div>

        </div>
      </template>
    </div>
  </div>
</template>