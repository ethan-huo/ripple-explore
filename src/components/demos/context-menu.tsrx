import { Menu as ArkMenu } from '@celados/ripple-ark/menu';

export function ContextMenu() @{
	<ArkMenu.Root
		{...{
			id: 'context-menu',
		}}
	>
		<ArkMenu.ContextTrigger>
			<div>Open context menu</div>
		</ArkMenu.ContextTrigger>
		<ArkMenu.Positioner>
			<ArkMenu.Content>
				@for (const item of data) {
					<ArkMenu.Item {...{ value: item.value }}>{item.label}</ArkMenu.Item>
				}
			</ArkMenu.Content>
		</ArkMenu.Positioner>
	</ArkMenu.Root>
}

const data = [
	{ value: 'copy', label: 'Copy' },
	{ value: 'cut', label: 'Cut' },
	{ value: 'paste', label: 'Paste' },
	{ value: 'rename', label: 'Rename' },
	{ value: 'delete', label: 'Delete' },
];
