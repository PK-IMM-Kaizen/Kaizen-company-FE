<script setup lang="ts">
import { computed } from 'vue'
import Logo from '~~/public/img/logo.jpg'

interface Props {
  size?: 'sm' | 'md' | 'lg'
  variant?: 'default' | 'white'
  src?: string
}

const props = withDefaults(defineProps<Props>(), {
  size: 'md',
  variant: 'default',
  src: Logo,
})

const logoSrc = computed(() => props.src)

const sizeConfig = {
  sm: {
    img: 'w-[36px] h-[36px]',
    text: 'text-xs'
  },
  md: {
    img: 'w-[44px] h-[44px]',
    text: 'text-sm'
  },
  lg: {
    img: 'w-[60px] h-[60px]',
    text: 'text-base'
  }
}
</script>

<template>
  <div class="flex items-center gap-[10px]">
    <img
        :src="logoSrc"
        alt="IMM Kaizen Logo"
        class="object-contain flex-shrink-0"
        :class="[
        sizeConfig[size].img,
        variant === 'white' ? 'mix-blend-screen brightness-[1.15]' : 'mix-blend-normal'
      ]"
    />

    <div class="leading-tight">
      <div
          class="font-['Montserrat',sans-serif] font-extrabold uppercase tracking-[0.04em]"
          :class="[
          sizeConfig[size].text,
          variant === 'white' ? 'text-white' : 'text-[#111]'
        ]"
      >
        IMM Kaizen
      </div>
      <div
          class="font-['Montserrat',sans-serif] font-medium text-[0.6rem] tracking-[0.12em] uppercase mt-[1px]"
          :class="variant === 'white' ? 'text-white/65' : 'text-[#888]'"
      >
        Komisariat Kaizen
      </div>
    </div>
  </div>
</template>

