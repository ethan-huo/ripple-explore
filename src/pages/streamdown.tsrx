import { Layout } from '@/Layout.tsrx';
import { ClientOnly } from '@celados/ripple-ark/client-only';
import { StreamdownPlayground } from '@/extensions/streamdown-playground.tsrx';

// Streamdown brings mermaid/shiki and heavy interactive state — render it
// client-only so SSR doesn't execute browser-only code at render time.
export function StreamdownPage() @{
	<>
		<Layout>
			<ClientOnly
				render={() => <StreamdownPlayground />}
				fallback={<div class="flex min-h-screen items-center justify-center text-muted-foreground">
					Loading playground…
				</div>}
			/>
		</Layout>
	</>
}
