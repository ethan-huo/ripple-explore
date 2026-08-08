import { Popover as ArkPopover } from '@celados/ripple-ark/popover';
import { Portal } from 'ripple';
import { LuX } from '../../lib/lucide-icons.tsrx';

export function Popover() @{
	<ArkPopover.Root
		{...{
			id: 'popover',
			portalled: true,
		}}
	>
		<ArkPopover.Trigger>Click me</ArkPopover.Trigger>
		<Portal target={document.body}>
			<ArkPopover.Positioner>
				<ArkPopover.Content>
					<ArkPopover.Arrow>
						<ArkPopover.ArrowTip />
					</ArkPopover.Arrow>

					<div>
						<ArkPopover.Title>
							<b>Quick Settings</b>
						</ArkPopover.Title>
						<ArkPopover.Description>
							Adjust your preferences and account settings from this convenient panel.
						</ArkPopover.Description>
						<button>Update Profile</button>
					</div>
					<ArkPopover.CloseTrigger>
						<LuX />
					</ArkPopover.CloseTrigger>
				</ArkPopover.Content>
			</ArkPopover.Positioner>
		</Portal>
	</ArkPopover.Root>
}
