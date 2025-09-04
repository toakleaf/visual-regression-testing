import { test, expect, beforeEach } from 'vitest'
import { page } from '@vitest/browser/context'
import { render, cleanup } from '@testing-library/react'
import FancyButton from './FancyButton'

beforeEach(() => {
  cleanup()
  document.body.innerHTML = ''
})

test('FancyButton primary variant desktop', async () => {
  render(
    <div data-testid="desktop-test">
      <FancyButton variant="primary" size="medium">
        Click Me
      </FancyButton>
    </div>
  )

  await page.viewport(1024, 768)
  
  await expect(page.getByTestId('desktop-test').getByRole('button')).toMatchScreenshot('fancy-button-primary-desktop')
})

test('FancyButton primary variant mobile', async () => {
  render(
    <div data-testid="mobile-test">
      <FancyButton variant="primary" size="medium">
        Click Me
      </FancyButton>
    </div>
  )

  await page.viewport(375, 812)

  await expect(page.getByTestId('mobile-test').getByRole('button')).toMatchScreenshot('fancy-button-primary-mobile')
})

test('FancyButton all variants', async () => {
  render(
    <div data-testid="button-container" style={{ display: 'flex', flexDirection: 'column', gap: '16px', padding: '20px', width: 'fit-content' }}>
      <FancyButton variant="primary" size="small">
        Small Primary
      </FancyButton>
      <FancyButton variant="primary" size="medium">
        Medium Primary
      </FancyButton>
      <FancyButton variant="primary" size="large">
        Large Primary
      </FancyButton>
      <FancyButton variant="secondary" size="medium">
        Secondary
      </FancyButton>
      <FancyButton variant="danger" size="medium">
        Danger
      </FancyButton>
      <FancyButton variant="primary" size="medium" disabled>
        Disabled
      </FancyButton>
      <FancyButton variant="primary" size="medium" loading>
        Loading
      </FancyButton>
    </div>
  )

  await page.viewport(1024, 768)

  await expect(page.getByTestId('button-container')).toMatchScreenshot('fancy-button-all-variants')
})

test('FancyButton loading state', async () => {
  render(
    <div data-testid="loading-test">
      <FancyButton variant="primary" size="medium" loading>
        Loading...
      </FancyButton>
    </div>
  )

  await page.viewport(400, 300)

  await expect(page.getByTestId('loading-test').getByRole('button')).toMatchScreenshot('fancy-button-loading')
})