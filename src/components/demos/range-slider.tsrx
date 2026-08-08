import { Slider as ArkSlider } from '@celados/ripple-ark/slider';

export function RangeSlider() @{
	<>
		<ArkSlider.Root
			{...{
				id: 'range-slider',
				defaultValue: [10, 60],
			}}
		>
			<ArkSlider.Context
				render={(api) => <>
					<div>
						<ArkSlider.Label>Quantity</ArkSlider.Label>
						<ArkSlider.ValueText>
							<b>{api.value.join(' - ')}</b>
						</ArkSlider.ValueText>
					</div>

					<ArkSlider.Control>
						<ArkSlider.Track>
							<ArkSlider.Range />
						</ArkSlider.Track>
						<ArkSlider.Thumb {...{ index: 0 }}>
							<ArkSlider.HiddenInput {...{ index: 0 }} />
						</ArkSlider.Thumb>
						<ArkSlider.Thumb {...{ index: 1 }}>
							<ArkSlider.HiddenInput {...{ index: 1 }} />
						</ArkSlider.Thumb>
					</ArkSlider.Control>
				</>}
			/>
		</ArkSlider.Root>
	</>
}
