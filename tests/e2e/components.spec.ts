import { expect, test, type Page } from '@playwright/test';
import { components } from '../../src/lib/components';

function failOnRuntimeErrors(page: Page) {
	const errors: string[] = [];

	page.on('pageerror', (error) => errors.push(error.message));
	page.on('console', (message) => {
		const isApplicationError =
			message.type() === 'error' && !message.text().startsWith('Failed to load resource:');
		if (isApplicationError || message.text().includes('[ripple] Hydration failed')) {
			errors.push(message.text());
		}
	});

	return errors;
}

for (const component of components) {
	test(`${component.label} mounts without runtime errors`, async ({ page }) => {
		const errors = failOnRuntimeErrors(page);

		await page.goto(`/components/${component.id}`);
		const demo = page.getByTestId('component-demo');
		await expect(demo).toBeVisible();
		await expect.poll(() => demo.locator('*').count()).toBeGreaterThan(0);
		await page.waitForTimeout(100);

		expect(errors).toEqual([]);
	});
}

test('Tags Input keeps its render callback reactive', async ({ page }) => {
	const errors = failOnRuntimeErrors(page);
	await page.goto('/components/tags-input');

	const input = page.getByPlaceholder('Add tag...');
	await input.fill('React');
	await input.press('Enter');

	await expect(page.getByText('React', { exact: true })).toBeVisible();
	expect(errors).toEqual([]);
});

test('rootless providers retain their children and interactions', async ({ page }) => {
	const errors = failOnRuntimeErrors(page);

	await page.goto('/components/dialog');
	await page.getByRole('button', { name: 'Open Dialog' }).click();
	await expect(page.getByRole('heading', { name: 'Edit profile' })).toBeVisible();

	await page.goto('/components/menu');
	await page.getByRole('button', { name: 'Actions' }).click();
	await expect(page.getByRole('menuitem', { name: 'Edit' })).toBeVisible();

	await page.goto('/components/nested-menu');
	await page.getByRole('button', { name: 'Click me' }).click();
	await expect(page.getByRole('menuitem', { name: 'Share' })).toBeVisible();

	expect(errors).toEqual([]);
});
