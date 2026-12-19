// astro.config.mjs
// ─────────────────────────────────────────────────────────
// Astro configuration for Cloudflare Pages deployment.
// Uses zero-JS-by-default approach; all motion is CSS-driven.
// ─────────────────────────────────────────────────────────
import { defineConfig } from 'astro/config';
import cloudflare from '@astrojs/cloudflare';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  // Output mode: static for maximum edge caching on Cloudflare Pages
  output: 'static',

  // Site URL for sitemap and canonical URLs
  site: 'https://artists-5-templates.pages.dev',

  // Cloudflare Pages adapter
  adapter: cloudflare(),

  // Integrations
  integrations: [
    sitemap({
      // Auto-generate sitemap from pages
      customPages: [],
      i18n: {
        defaultLocale: 'en',
        locales: {
          en: 'en-US',
        },
      },
    }),
  ],

  // Vite optimizations
  vite: {
    css: {
      modules: {
        // Scoped class naming for CSS Modules
        generateScopedName: '[hash:base64:5]',
      },
    },
    build: {
      cssMinify: true,
      cssCodeSplit: true,
    },
  },

  // Image optimization settings
  image: {
    domains: [],
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'picsum.photos',
      },
    ],
    // Sharp for compile-time optimization (Cloudflare doesn't support runtime sharp)
    service: {
      entrypoint: 'astro:assets/services/sharp',
    },
  },

  // Compress HTML output
  compressHTML: true,
});
