<template>
  <div class="min-h-screen flex flex-col bg-canvas text-white">

    <NavbarKaizen />

    <main class="flex-1 pt-16">
      <slot />
    </main>

    <FooterKaizen />

  </div>
</template>