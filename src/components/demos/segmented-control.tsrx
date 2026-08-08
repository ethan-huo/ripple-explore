import { SegmentGroup as ArkSegmentGroup } from '@celados/ripple-ark/segment-group';

export function SegmentedControl() @{
	<>
		<ArkSegmentGroup.Root
			{...{
				id: 'segmented-control',
				defaultValue: 'ripplejs',
				orientation: 'horizontal',
			}}
		>
			<ArkSegmentGroup.Indicator />
			@for (const opt of items) {
				<ArkSegmentGroup.Item {...{ value: opt.value }}>
					<ArkSegmentGroup.ItemText {...{ value: opt.value }}>{opt.label}</ArkSegmentGroup.ItemText>
					<ArkSegmentGroup.ItemHiddenInput {...{ value: opt.value }} />
				</ArkSegmentGroup.Item>
			}
		</ArkSegmentGroup.Root>
	</>
}

const items = [
	{ value: 'react', label: 'React' },
	{ value: 'vue', label: 'Vue' },
	{ value: 'ripplejs', label: 'RippleJS' },
	{ value: 'svelte', label: 'Svelte' },
];
