<script setup lang="ts">
const divisions = [
  {
    id: '1',
    name: 'Bidang Organisasi',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation.',
    color: 'var(--accent)'
  },
  {
    id: '2',
    name: 'Bidang Perkaderan',
    description: 'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia.',
    color: 'var(--primary)'
  },
  {
    id: '3',
    name: 'Bidang Hikmah Politik Kebijakan Publik',
    description: 'Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est.',
    color: 'var(--info)'
  },
  {
    id: '4',
    name: 'Bidang Riset Pengembangan Keilmuan',
    description: 'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto.',
    color: 'var(--accent-light)'
  },
  {
    id: '5',
    name: 'Bidang Tabligh',
    description: 'Amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip.',
    color: 'var(--success)'
  },
  {
    id: '6',
    name: 'Bidang Sosial Pemberdayaan Masyarakat',
    description: 'At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati.',
    color: 'var(--neutral-600)'
  },
  {
    id: '7',
    name: 'Bidang Ekonomi Kewirausahaan',
    description: 'Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?',
    color: 'var(--gold)'
  },
  {
    id: '8',
    name: 'Bidang Immawati',
    description: 'Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus.',
    color: 'var(--brand-muted)'
  },
  {
    id: '9',
    name: 'Bidang Seni Budaya & Olahraga',
    description: 'Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur.',
    color: 'var(--ink-muted)'
  },
  {
    id: '10',
    name: 'Bidang Media & Komunikasi',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Dictumst quisque sagittis purus sit amet volutpat consequat.',
    color: 'var(--neutral-800)'
  }
]
</script>

<template>
  <div class="bg-[var(--background)]">
    <div class="py-14 bg-[var(--brand)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="section-label !text-white/70 mb-2">
          Struktur Organisasi
        </div>
        <h1 class="text-3xl font-display text-white">
          Profil Bidang
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="space-y-8">

        <div
            v-for="(div, idx) in divisions"
            :key="div.id"
            class="card overflow-hidden"
        >
          <div class="grid grid-cols-1 lg:grid-cols-2">

            <div
                class="overflow-hidden min-h-[240px] bg-[var(--surface-2)]"
                :class="idx % 2 === 1 ? 'lg:order-2' : ''"
            >
              <ImageFallback text="Gambar Belum Ditentukan" class="w-full h-full min-h-[240px]" />
            </div>

            <div
                class="p-8 flex flex-col justify-center bg-[var(--card)]"
                :class="idx % 2 === 1 ? 'lg:order-1' : ''"
            >
              <div class="flex items-center gap-3 mb-4">
                <div class="w-8 h-1 rounded" :style="{ backgroundColor: div.color }"></div>
                <span
                    class="font-display text-xs font-bold uppercase tracking-widest"
                    :style="{ color: div.color }"
                >
                  Bidang {{ String(idx + 1).padStart(2, '0') }}
                </span>
              </div>

              <h2 class="text-xl font-display text-[var(--text-primary)] mb-4">
                {{ div.name }}
              </h2>

              <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
                {{ div.description }}
              </p>
            </div>

          </div>
        </div>

      </div>
    </div>
  </div>
</template>