import { AngleSlider as ArkAngleSlider } from '@celados/ripple-ark/angle-slider';

export function AngleSlider() @{
	<>
		<ArkAngleSlider.Root
			{...{
				id: 'angle-slider',
			}}
		>
			<ArkAngleSlider.Context
				render={(api) => <>
					<ArkAngleSlider.Label>Wind direction</ArkAngleSlider.Label>
					<ArkAngleSlider.Control>
						<ArkAngleSlider.Thumb />
						<ArkAngleSlider.MarkerGroup>
							@for (const value of [0, 45, 90, 135, 180, 225, 270, 315]) {
								<ArkAngleSlider.Marker {...{ value }}></ArkAngleSlider.Marker>
							}
						</ArkAngleSlider.MarkerGroup>
					</ArkAngleSlider.Control>
					<ArkAngleSlider.ValueText>{api.value}°</ArkAngleSlider.ValueText>
					<ArkAngleSlider.HiddenInput />
				</>}
			/>
		</ArkAngleSlider.Root>
	</>
}
