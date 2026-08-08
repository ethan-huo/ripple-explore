import { Tooltip as ArkTooltip } from '@celados/ripple-ark/tooltip';
import { Portal } from 'ripple';

export function Tooltip() @{
	<ArkTooltip.Root
		{...{
			id: 'tooltip',
		}}
	>
		<ArkTooltip.Context
			render={(api) => <>
				<ArkTooltip.Trigger>Hover me</ArkTooltip.Trigger>
				<Portal target={document.body}>
					@if (api.open) {
						<ArkTooltip.Positioner>
							<ArkTooltip.Content>
								<ArkTooltip.Arrow>
									<ArkTooltip.ArrowTip />
								</ArkTooltip.Arrow>
								Tooltip
							</ArkTooltip.Content>
						</ArkTooltip.Positioner>
					}
				</Portal>
			</>}
		/>
	</ArkTooltip.Root>
}
