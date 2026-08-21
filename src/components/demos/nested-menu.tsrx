import { Menu as ArkMenu } from '@celados/ripple-ark/menu';
import { Portal } from 'ripple';
import { LuChevronDown, LuChevronRight } from '../../lib/lucide-icons.tsrx';

export function NestedMenu() @{
	// 0.6 wires setParent/setChild when a Menu.Root nests inside another.
	// Manual useMenu + setTimeout + getTriggerItemProps hits a dead service.
	<ArkMenu.Root
		{...{
			id: '1',
			'aria-label': 'File',
		}}
	>
		<ArkMenu.Trigger>
			Click me
			<ArkMenu.Indicator>
				<LuChevronDown />
			</ArkMenu.Indicator>
		</ArkMenu.Trigger>
		<Portal target={document.body}>
			<ArkMenu.Positioner>
				<ArkMenu.Content>
					@for (const item of data) {
						<ArkMenu.Item value={item.value}>{item.label}</ArkMenu.Item>
					}
					<ArkMenu.Root
						{...{
							id: '2',
							'aria-label': 'Share',
						}}
					>
						<ArkMenu.TriggerItem>
							Share
							<ArkMenu.Indicator>
								<LuChevronRight />
							</ArkMenu.Indicator>
						</ArkMenu.TriggerItem>
						<Portal target={document.body}>
							<ArkMenu.Positioner>
								<ArkMenu.Content>
									@for (const item of shareMenuData) {
										<ArkMenu.Item value={item.value}>{item.label}</ArkMenu.Item>
									}
								</ArkMenu.Content>
							</ArkMenu.Positioner>
						</Portal>
					</ArkMenu.Root>
				</ArkMenu.Content>
			</ArkMenu.Positioner>
		</Portal>
	</ArkMenu.Root>
}

const data = [
	{ value: 'new', label: 'New File' },
	{ value: 'open', label: 'Open File' },
	{ value: 'save', label: 'Save' },
	{ value: 'export', label: 'Export' },
];

const shareMenuData = [
	{ value: 'email', label: 'Email' },
	{ value: 'copy-link', label: 'Copy Link' },
	{ value: 'social', label: 'Social Media' },
	{ value: 'print', label: 'Print' },
];
