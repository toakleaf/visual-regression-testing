import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react-swc'
import { playwright } from '@vitest/browser/providers/playwright'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  optimizeDeps: {
    include: [
      'react',
      '@testing-library/react',
      '@testing-library/jest-dom',
      '@vitest/browser/context'
    ]
  },
  test: {
    // Include visual tests co-located with components
    include: ['src/**/*.{test,spec}.{js,mjs,cjs,ts,mts,cts,jsx,tsx}', 'src/**/*.visual.test.{js,mjs,cjs,ts,mts,cts,jsx,tsx}'],
    browser: {
      enabled: true,
      provider: playwright({
        // Docker-optimized Playwright options
        launchOptions: {
          args: [
            '--no-sandbox', 
            '--disable-setuid-sandbox',
            '--disable-dev-shm-usage',
            '--disable-web-security',
            '--disable-features=VizDisplayCompositor'
          ]
        }
      }),
      headless: true,
      screenshotFailures: false, // Let vitest handle screenshot failures
      instances: [
        {
          browser: 'chromium',
        }
      ]
    },
    environment: 'jsdom',
    // Docker-friendly timeout settings
    testTimeout: 30000,
    hookTimeout: 10000,
  },
})
