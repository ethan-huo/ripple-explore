import { Select as ArkSelect } from '@celados/ripple-ark/select';
import { createSelectCollection } from '@celados/ripple-ark';
import { Portal } from 'ripple';
import { LuChevronDown, LuCheck } from '../../lib/lucide-icons.tsrx';

export function Select() @{
	const collection = createSelectCollection({
		items: data,
		itemToValue: (item) => item.value,
		itemToString: (item) => item.label,
	});

	<>
		<ArkSelect.Root
			{...{
				id: 'select',
				collection,
			}}
		>
			<ArkSelect.Context
				render={(api) => <>
					<ArkSelect.Label>Label</ArkSelect.Label>
					<ArkSelect.Control>
						<ArkSelect.Trigger>
							<span>{api.valueAsString || 'Select option'}</span>
							<LuChevronDown />
						</ArkSelect.Trigger>
					</ArkSelect.Control>
					<Portal target={document.body}>
						<ArkSelect.Positioner>
							<ArkSelect.Content>
								@for (const item of collection.items) {
									<ArkSelect.Item {...{ item }}>
										<ArkSelect.ItemText {...{ item }}>{item.label}</ArkSelect.ItemText>
										<ArkSelect.ItemIndicator {...{ item }}>
											<LuCheck />
										</ArkSelect.ItemIndicator>
									</ArkSelect.Item>
								}
							</ArkSelect.Content>
						</ArkSelect.Positioner>
					</Portal>
				</>}
			/>
		</ArkSelect.Root>
	</>
}

const data = [
	{ value: 'apple', label: 'Apple' },
	{ value: 'banana', label: 'Banana' },
	{ value: 'cherry', label: 'Cherry' },
	{ value: 'grape', label: 'Grape' },
	{ value: 'orange', label: 'Orange' },
];
