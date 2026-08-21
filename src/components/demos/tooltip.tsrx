import { Tooltip as ArkTooltip } from '@celados/ripple-ark/tooltip';
import { Portal } from 'ripple';

export function Tooltip() @{
	<ArkTooltip.Root
		{...{
			id: 'tooltip',
			lazyMount: true,
			unmountOnExit: true,
		}}
	>
		<ArkTooltip.Trigger>Hover me</ArkTooltip.Trigger>
		<Portal target={document.body}>
			<ArkTooltip.Positioner>
				<ArkTooltip.Content>
					<ArkTooltip.Arrow>
						<ArkTooltip.ArrowTip />
					</ArkTooltip.Arrow>
					Tooltip
				</ArkTooltip.Content>
			</ArkTooltip.Positioner>
		</Portal>
	</ArkTooltip.Root>
}
