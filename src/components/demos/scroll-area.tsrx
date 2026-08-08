import { ScrollArea as ArkScrollArea } from '@celados/ripple-ark/scroll-area';

export function ScrollArea() @{
	<>
		<ArkScrollArea.Root
			{...{
				id: 'scroll-area',
			}}
		>
			<ArkScrollArea.Viewport>
				<ArkScrollArea.Content>
					@for (const index of Array.from({ length: 50 }, (_, i) => i)) {
						<div>
							Item
							{index + 1}
						</div>
					}
				</ArkScrollArea.Content>
			</ArkScrollArea.Viewport>
			<ArkScrollArea.Scrollbar>
				<ArkScrollArea.Thumb />
			</ArkScrollArea.Scrollbar>
		</ArkScrollArea.Root>
	</>
}
