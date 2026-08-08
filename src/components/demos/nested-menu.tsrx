import { useMenu } from '@celados/ripple-ark';
import { Menu as ArkMenu } from '@celados/ripple-ark/menu';
import { track, Portal } from 'ripple';
import { LuChevronDown, LuChevronRight } from '../../lib/lucide-icons.tsrx';

export function NestedMenu() @{
	// Level 1 - File Menu
	let fileMenu = useMenu({
		id: '1',
		'aria-label': 'File',
	});

	// Level 2 - Share Menu
	let shareMenu = useMenu({
		id: '2',
		'aria-label': 'Share',
	});

	setTimeout(() => {
		fileMenu.value.setChild(shareMenu.service);
		shareMenu.value.setParent(fileMenu.service);
	});

	// Share menu trigger
	const shareMenuTriggerProps = track(() => fileMenu.value.getTriggerItemProps(shareMenu.value));

	<>
		<ArkMenu.RootProvider value={fileMenu}>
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
						<ArkMenu.TriggerItem {...shareMenuTriggerProps.value}>
							Share
							<ArkMenu.Indicator>
								<LuChevronRight />
							</ArkMenu.Indicator>
						</ArkMenu.TriggerItem>
					</ArkMenu.Content>
				</ArkMenu.Positioner>
			</Portal>

			<ArkMenu.RootProvider value={shareMenu}>
				<Portal target={document.body}>
					<ArkMenu.Positioner>
						<ArkMenu.Content>
							@for (const item of shareMenuData) {
								<ArkMenu.Item value={item.value}>{item.label}</ArkMenu.Item>
							}
						</ArkMenu.Content>
					</ArkMenu.Positioner>
				</Portal>
			</ArkMenu.RootProvider>
		</ArkMenu.RootProvider>
	</>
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
