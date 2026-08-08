import { Collapsible as ArkCollapsible } from '@celados/ripple-ark/collapsible';

export function Collapsible() @{
	<>
		<ArkCollapsible.Root
			{...{
				id: 'collapsible',
			}}
		>
			<ArkCollapsible.Trigger>Ripple JS Info</ArkCollapsible.Trigger>
			<ArkCollapsible.Content>
				<p>
					Ripple was designed to be a JS/TS-first framework, rather than HTML-first. Ripple modules
					have their own .tsrx extension, and these modules fully support TypeScript. By introducing
					a new extension, it allows Ripple to invent its own superset language, which plays really
					nicely with TypeScript and JSX, but with a few interesting touches. In my experience, this
					has led to better DX not only for humans, but also for LLMs.
					<a href="https://www.tsrxjs.com/">Check out Docs</a>
				</p>
			</ArkCollapsible.Content>
		</ArkCollapsible.Root>
	</>
}
