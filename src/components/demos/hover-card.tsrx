import { HoverCard as ArkHoverCard } from '@celados/ripple-ark/hover-card';
import { Portal } from 'ripple';

export function HoverCard() @{
	<ArkHoverCard.Root
		{...{
			id: 'hover-card',
		}}
	>
		<ArkHoverCard.Context
			render={(api) => <>
				<ArkHoverCard.Trigger
					href="https://x.com/ripple__js"
					target="_blank"
					rel="noreferrer noopener"
				>
					<img alt="Ripple JS" src="https://www.tsrxjs.com/favicon.svg" />
				</ArkHoverCard.Trigger>

				@if (api.open) {
					<Portal target={document.body}>
						<ArkHoverCard.Positioner>
							<ArkHoverCard.Content>
								<ArkHoverCard.Arrow>
									<ArkHoverCard.ArrowTip />
								</ArkHoverCard.Arrow>
								<div>
									<img alt="Ripple JS" src="https://www.tsrxjs.com/favicon.svg" />

									<div>
										<div>
											<p>Ripple JS</p>
											<p>ripple__js.value</p>
										</div>
										<p>
											<span>A framework that plays really nicely with TypeScript and JSX.</span>
											Learn more at
											<a href="https://www.tsrxjs.com" target="_blank" rel="noreferrer noopener">
												ripplejs.com
											</a>
										</p>
										<div>
											<div>
												<p>2</p>
												<p>Following</p>
											</div>
											<div>
												<p>4,000</p>
												<p>Followers</p>
											</div>
										</div>
									</div>
								</div>
							</ArkHoverCard.Content>
						</ArkHoverCard.Positioner>
					</Portal>
				}
			</>}
		/>
	</ArkHoverCard.Root>
}
