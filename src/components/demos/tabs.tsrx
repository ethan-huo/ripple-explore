import { Tabs as ArkTabs } from '@celados/ripple-ark/tabs';

export function Tabs() @{
	<>
		<ArkTabs.Root
			{...{
				id: 'tabs',
				defaultValue: 'overview',
			}}
		>
			<ArkTabs.List>
				@for (const item of data) {
					<ArkTabs.Trigger {...{ value: item.value }}>{item.label}</ArkTabs.Trigger>
				}
			</ArkTabs.List>
			@for (const item of data) {
				<ArkTabs.Content {...{ value: item.value }}>
					<p>{item.content}</p>
				</ArkTabs.Content>
			}
		</ArkTabs.Root>
	</>
}

const data = [
	{
		value: 'overview',
		label: 'Overview',
		content: 'Get an overview of the project and its main features.',
	},
	{
		value: 'features',
		label: 'Features',
		content: 'Explore the powerful features that make this framework special.',
	},
	{
		value: 'docs',
		label: 'Documentation',
		content: 'Read the comprehensive documentation and guides.',
	},
	{
		value: 'community',
		label: 'Community',
		content: 'Join our growing community of developers and contributors.',
	},
];
