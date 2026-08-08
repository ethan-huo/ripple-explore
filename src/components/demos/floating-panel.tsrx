import { FloatingPanel as ArkFloatingPanel } from '@celados/ripple-ark/floating-panel';
import { Portal } from 'ripple';
import { LuX, LuMinus, LuMaximize2, LuArrowDownLeft } from '../../lib/lucide-icons.tsrx';

export function FloatingPanel() @{
	<ArkFloatingPanel.Root
		{...{
			id: 'floating-panel',
		}}
	>
		<ArkFloatingPanel.Context
			render={(api) => <>
				<ArkFloatingPanel.Trigger>Open Panel</ArkFloatingPanel.Trigger>
				@if (api.open) {
					<Portal target={document.body}>
						<ArkFloatingPanel.Positioner>
							<ArkFloatingPanel.Content>
								<ArkFloatingPanel.DragTrigger>
									<ArkFloatingPanel.Header>
										<ArkFloatingPanel.Title>Settings</ArkFloatingPanel.Title>
										<ArkFloatingPanel.Control>
											<ArkFloatingPanel.StageTrigger {...{ stage: 'minimized' }}>
												<LuMinus />
											</ArkFloatingPanel.StageTrigger>
											<ArkFloatingPanel.StageTrigger {...{ stage: 'maximized' }}>
												<LuMaximize2 />
											</ArkFloatingPanel.StageTrigger>
											<ArkFloatingPanel.StageTrigger {...{ stage: 'default' }}>
												<LuArrowDownLeft />
											</ArkFloatingPanel.StageTrigger>
											<ArkFloatingPanel.CloseTrigger>
												<LuX />
											</ArkFloatingPanel.CloseTrigger>
										</ArkFloatingPanel.Control>
									</ArkFloatingPanel.Header>
								</ArkFloatingPanel.DragTrigger>
								<ArkFloatingPanel.Body>
									<label>
										<span>Theme</span>
										<select defaultValue="system">
											<option value="light">Light</option>
											<option value="dark">Dark</option>
											<option value="system">System</option>
										</select>
									</label>

									<label>
										<span>Auto-save</span>
										<input type="checkbox" checked={true} />
									</label>
								</ArkFloatingPanel.Body>

								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'n' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'e' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'w' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 's' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'ne' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'se' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'sw' }} />
								<ArkFloatingPanel.ResizeTrigger {...{ axis: 'nw' }} />
							</ArkFloatingPanel.Content>
						</ArkFloatingPanel.Positioner>
					</Portal>
				}
			</>}
		/>
	</ArkFloatingPanel.Root>
}
