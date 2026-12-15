import { defineConfig } from 'astro/config';
import tailwind from '@tailwindcss/vite';

export default defineConfig({
  site: 'http://192.155.98.186',
  base: '/intel-ai',
  output: 'static',
  trailingSlash: 'always',
  vite: { plugins: [tailwind()] },
});
