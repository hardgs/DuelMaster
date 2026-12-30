import { test, expect } from '@playwright/test';

test.describe('Authentication', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/');
    // Wait for app to load
    await page.waitForSelector('#app:not([style*="display: none"])', { timeout: 10000 });
  });
  
  test('should show login page by default', async ({ page }) => {
    await expect(page.locator('.auth-card')).toBeVisible();
    await expect(page.locator('.auth-title')).toContainText('Welcome Back');
  });
  
  test('should register a new user', async ({ page }) => {
    // Click register link
    await page.click('a[data-route="register"]');
    await expect(page.locator('.auth-title')).toContainText('Create Account');
    
    // Fill registration form
    const username = `testuser_${Date.now()}`;
    await page.fill('#username', username);
    await page.fill('#email', `${username}@test.com`);
    await page.fill('#password', 'password123');
    await page.fill('#confirmPassword', 'password123');
    
    // Submit
    await page.click('button[type="submit"]');
    
    // Should redirect to lobby
    await page.waitForURL('**/#lobby', { timeout: 10000 });
    await expect(page.locator('.page-title')).toContainText('Duel Lobby');
  });
  
  test('should login with existing user', async ({ page }) => {
    // First register
    const username = `testuser_${Date.now()}`;
    await page.click('a[data-route="register"]');
    await page.fill('#username', username);
    await page.fill('#email', `${username}@test.com`);
    await page.fill('#password', 'password123');
    await page.fill('#confirmPassword', 'password123');
    await page.click('button[type="submit"]');
    await page.waitForURL('**/#lobby');
    
    // Logout
    await page.click('#user-menu-btn');
    await page.click('#logout-btn');
    await page.waitForURL('**/#login');
    
    // Login again
    await page.fill('input[name="username"]', username);
    await page.fill('input[name="password"]', 'password123');
    await page.click('button[type="submit"]');
    
    await page.waitForURL('**/#lobby');
    await expect(page.locator('.page-title')).toContainText('Duel Lobby');
  });
  
  test('should show error for invalid login', async ({ page }) => {
    await page.fill('input[name="username"]', 'nonexistent');
    await page.fill('input[name="password"]', 'wrongpassword');
    await page.click('button[type="submit"]');
    
    await expect(page.locator('.toast-error')).toBeVisible();
  });
  
  test('should validate registration form', async ({ page }) => {
    await page.click('a[data-route="register"]');
    
    // Try submit empty form
    await page.click('button[type="submit"]');
    
    // Should show validation errors (browser native)
    await expect(page.locator('#username:invalid')).toBeTruthy();
  });
});

test.describe('Navigation', () => {
  test.beforeEach(async ({ page }) => {
    // Login first
    await page.goto('/');
    await page.waitForSelector('#app:not([style*="display: none"])', { timeout: 10000 });
    
    const username = `testuser_${Date.now()}`;
    await page.click('a[data-route="register"]');
    await page.fill('#username', username);
    await page.fill('#email', `${username}@test.com`);
    await page.fill('#password', 'password123');
    await page.fill('#confirmPassword', 'password123');
    await page.click('button[type="submit"]');
    await page.waitForURL('**/#lobby');
  });
  
  test('should navigate to deck builder', async ({ page }) => {
    await page.click('button[data-route="deck"]');
    await page.waitForURL('**/#deck');
    await expect(page.locator('.page-title')).toContainText('Deck Builder');
  });
  
  test('should navigate to shop', async ({ page }) => {
    await page.click('button[data-route="shop"]');
    await page.waitForURL('**/#shop');
    await expect(page.locator('.page-title')).toContainText('Card Shop');
  });
  
  test('should navigate to profile', async ({ page }) => {
    await page.click('button[data-route="profile"]');
    await page.waitForURL('**/#profile');
    await expect(page.locator('.page-title')).toContainText('Profile');
  });
});

test.describe('Responsive Design', () => {
  test('should work on mobile viewport', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 667 });
    await page.goto('/');
    await page.waitForSelector('#app:not([style*="display: none"])', { timeout: 10000 });
    
    // Mobile menu should be visible
    await expect(page.locator('.mobile-menu-btn')).toBeVisible();
    
    // Open mobile menu
    await page.click('.mobile-menu-btn');
    await expect(page.locator('.main-nav.mobile-open')).toBeVisible();
  });
  
  test('should work on tablet viewport', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/');
    await page.waitForSelector('#app:not([style*="display: none"])', { timeout: 10000 });
    
    // Navigation should be visible
    await expect(page.locator('.main-nav')).toBeVisible();
  });
  
  test('should work on desktop viewport', async ({ page }) => {
    await page.setViewportSize({ width: 1920, height: 1080 });
    await page.goto('/');
    await page.waitForSelector('#app:not([style*="display: none"])', { timeout: 10000 });
    
    // All nav items visible
    await expect(page.locator('.nav-label')).toHaveCount(4);
  });
});