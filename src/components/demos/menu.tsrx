import { Menu as ArkMenu } from '@celados/ripple-ark/menu';
import { Portal } from 'ripple';
import { LuChevronDown } from '../../lib/lucide-icons.tsrx';

export function Menu() @{
	<ArkMenu.Root
		{...{
			id: 'menu',
		}}
	>
		<ArkMenu.Trigger>
			Actions
			<ArkMenu.Indicator>
				<LuChevronDown />
			</ArkMenu.Indicator>
		</ArkMenu.Trigger>
		<Portal target={document.body}>
			<ArkMenu.Positioner>
				<ArkMenu.Content>
					@for (const item of data) {
						<ArkMenu.Item {...{ value: item.value }}>{item.label}</ArkMenu.Item>
					}
				</ArkMenu.Content>
			</ArkMenu.Positioner>
		</Portal>
	</ArkMenu.Root>
}

const data = [
	{ value: 'edit', label: 'Edit' },
	{ value: 'duplicate', label: 'Duplicate' },
	{ value: 'archive', label: 'Archive' },
	{ value: 'delete', label: 'Delete' },
];
