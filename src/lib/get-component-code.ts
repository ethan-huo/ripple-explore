import { demoSources } from '@celados/ripple-ark/demo-sources';

export function toPascalCase(str: string): string {
	return str
		.split('-')
		.map((word) => word.charAt(0).toUpperCase() + word.slice(1).toLowerCase())
		.join('');
}

export function getComponentCode(id: string) {
	const code = demoSources[id];
	if (!code) return code;

	const pascalCaseId = toPascalCase(id);

	// Use regex to find "export function ComponentName" and replace with pascal case id
	return code
		.replace(/export function \w+/g, `export function ${pascalCaseId}`)
		.replaceAll("from '../index.ts'", "from '@celados/ripple-ark'")
		.replaceAll("from '../index'", "from '@celados/ripple-ark'")
		.replaceAll("from '../components.ts'", "from '@celados/ripple-ark'")
		.replaceAll("from '../components'", "from '@celados/ripple-ark'")
		.replaceAll('../internal/lucide-icons.tsrx', './lib/lucide-icons.tsrx')
		.replaceAll('../internal/track-split.ts', './lib/track-split.ts')
		.replaceAll('../internal/track-split', './lib/track-split.ts');
}
