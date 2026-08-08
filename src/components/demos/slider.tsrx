import { Slider as ArkSlider } from '@celados/ripple-ark/slider';

export function Slider() @{
	<>
		<ArkSlider.Root
			{...{
				id: 'slider',
				min: -50,
				max: 50,
				defaultValue: [20],
			}}
		>
			<ArkSlider.Context
				render={(api) => <>
					<div>
						<ArkSlider.Label>Quantity</ArkSlider.Label>
						<ArkSlider.ValueText>
							<b>{api.value.at(0)}</b>
						</ArkSlider.ValueText>
					</div>

					<ArkSlider.Control>
						<ArkSlider.Track>
							<ArkSlider.Range />
						</ArkSlider.Track>
						<ArkSlider.Thumb {...{ index: 0 }}>
							<ArkSlider.HiddenInput {...{ index: 0 }} />
						</ArkSlider.Thumb>
					</ArkSlider.Control>
				</>}
			/>
		</ArkSlider.Root>
	</>
}
