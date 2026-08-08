import { Dialog as ArkDialog } from '@celados/ripple-ark/dialog';
import { Portal } from 'ripple';
import { LuX } from '../../lib/lucide-icons.tsrx';

export function Dialog() @{
	<ArkDialog.Root
		{...{
			id: 'dialog',
		}}
	>
		<ArkDialog.Trigger>Open Dialog</ArkDialog.Trigger>
		<Portal target={document.body}>
			<ArkDialog.Backdrop />
			<ArkDialog.Positioner>
				<ArkDialog.Content>
					<ArkDialog.Title>Edit profile</ArkDialog.Title>
					<ArkDialog.Description>
						Make changes to your profile here. Click save when you are done.
					</ArkDialog.Description>

					<div>
						<input placeholder="Enter name..." />
						<button>Save</button>
					</div>
					<ArkDialog.CloseTrigger>
						<LuX />
					</ArkDialog.CloseTrigger>
				</ArkDialog.Content>
			</ArkDialog.Positioner>
		</Portal>
	</ArkDialog.Root>
}
