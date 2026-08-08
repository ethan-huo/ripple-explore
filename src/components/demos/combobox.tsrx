import { Combobox as ArkCombobox } from '@celados/ripple-ark/combobox';
import { createComboboxCollection } from '@celados/ripple-ark';
import { createFilter } from '@zag-js/i18n-utils';
import { track, Portal } from 'ripple';
import { LuChevronsUpDown } from '../../lib/lucide-icons.tsrx';

export function Combobox() @{
	let options = track(comboboxData);
	let currentInputValue = '';

	const filter = createFilter({ sensitivity: 'base' });

	const collection = track(
		() => createComboboxCollection({
			items: options.value,
			itemToValue: (item) => item.code,
			itemToString: (item) => item.label,
		}),
	);

	<ArkCombobox.Root
		{...{
			id: 'combobox',
			collection,
			onInputValueChange(details) {
				let inputValue = details?.inputValue ?? '';
				if (inputValue === currentInputValue) return;
				currentInputValue = inputValue;
				const filtered = comboboxData.filter((item) => filter.contains(item.label, inputValue));
				const nextOptions =
					inputValue && filtered.length > 0 ? filtered : comboboxData;
				queueMicrotask(() => {
					if (options.value !== nextOptions) options.value = nextOptions;
				});
			},
			placeholder: 'Type or select country',
		}}
	>
		<ArkCombobox.Label>Nationality</ArkCombobox.Label>
		<ArkCombobox.Control>
			<ArkCombobox.Input />
			<ArkCombobox.Trigger onClick={() => (options.value = comboboxData)}>
				<LuChevronsUpDown />
			</ArkCombobox.Trigger>
		</ArkCombobox.Control>
		<Portal target={document.body}>
			<ArkCombobox.Positioner>
				@if (options.value.length > 0) {
					<ArkCombobox.Content>
						@for (let item of options.value) {
							<ArkCombobox.Item {...{ item }}>{item.label}</ArkCombobox.Item>
						}
					</ArkCombobox.Content>
				}
			</ArkCombobox.Positioner>
		</Portal>
	</ArkCombobox.Root>
}

const comboboxData = [
	{ label: 'Zambia', code: 'ZA' },
	{ label: 'Benin', code: 'BN' },
	{ label: 'Canada', code: 'CA' },
	{ label: 'United States', code: 'US' },
	{ label: 'Japan', code: 'JP' },
	{ label: 'Nigeria', code: 'NG' },
	{ label: 'Albania', code: 'AL' },
	{ label: 'Algeria', code: 'DZ' },
	{ label: 'American Samoa', code: 'AS' },
	{ label: 'Andorra', code: 'AD' },
	{ label: 'Angola', code: 'AO' },
	{ label: 'Anguilla', code: 'AI' },
	{ label: 'Antarctica', code: 'AQ' },
	{ label: 'Australia', code: 'AU' },
	{ label: 'Austria', code: 'AT' },
	{ label: 'Azerbaijan', code: 'AZ' },
	{ label: 'Bahamas', code: 'BS' },
	{ label: 'Bahrain', code: 'BH' },
	{ label: 'Madagascar', code: 'MG' },
	{ label: 'Malawi', code: 'MW' },
	{ label: 'Malaysia', code: 'MY' },
	{ label: 'Maldives', code: 'MV' },
	{ label: 'Mali', code: 'ML' },
	{ label: 'Malta', code: 'MT' },
	{ label: 'Togo', code: 'TG' },
	{ label: 'Tokelau', code: 'TK' },
	{ label: 'Tonga', code: 'TO' },
	{ label: 'Trinidad and Tobago', code: 'TT' },
	{ label: 'Tunisia', code: 'TN' },
];
