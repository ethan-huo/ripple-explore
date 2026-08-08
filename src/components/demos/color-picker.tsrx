import { ColorPicker as ArkColorPicker } from '@celados/ripple-ark/color-picker';
import { parseColor } from '@celados/ripple-ark';
import { Portal } from 'ripple';
import { LuPipette } from '../../lib/lucide-icons.tsrx';

export function ColorPicker() @{
	let presets = ['#f47373', '#697689', '#38a169', '#3182ce'];

	<>
		<ArkColorPicker.Root
			{...{
				id: 'color-picker',
				defaultValue: parseColor('#38a169').toFormat('hsla'),
				format: 'hsla',
			}}
		>
			<ArkColorPicker.Context
				render={(api) => <>
					<ArkColorPicker.Label>
						<span>Color:</span>
						{api.value.toString('hex')}
					</ArkColorPicker.Label>

					<ArkColorPicker.Control>
						<ArkColorPicker.Trigger>
							<ArkColorPicker.TransparencyGrid {...{ size: '8px' }} />
							<ArkColorPicker.Swatch {...{ value: api.value }} />
						</ArkColorPicker.Trigger>
						<ArkColorPicker.ChannelInput {...{ channel: 'hex' }} />
						<ArkColorPicker.ChannelInput {...{ channel: 'alpha' }} />
					</ArkColorPicker.Control>

					<Portal target={document.body}>
						<ArkColorPicker.Positioner>
							<ArkColorPicker.Content>
								<div>
									<ArkColorPicker.Area>
										<ArkColorPicker.AreaBackground />
										<ArkColorPicker.AreaThumb />
									</ArkColorPicker.Area>

									<div>
										<div>
											<ArkColorPicker.ChannelSlider {...{ channel: 'hue' }}>
												<ArkColorPicker.ChannelSliderTrack {...{ channel: 'hue' }} />
												<ArkColorPicker.ChannelSliderThumb {...{ channel: 'hue' }} />
											</ArkColorPicker.ChannelSlider>

											<ArkColorPicker.ChannelSlider {...{ channel: 'alpha' }}>
												<ArkColorPicker.TransparencyGrid {...{ size: '12px' }} />
												<ArkColorPicker.ChannelSliderTrack {...{ channel: 'alpha' }} />
												<ArkColorPicker.ChannelSliderThumb {...{ channel: 'alpha' }} />
											</ArkColorPicker.ChannelSlider>
										</div>
										<ArkColorPicker.EyeDropperTrigger>
											<LuPipette />
										</ArkColorPicker.EyeDropperTrigger>
									</div>

									@if (api.format.startsWith('hsl')) {
										<div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'hue' }} />
												<span>H</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'saturation' }} />
												<span>S</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'lightness' }} />
												<span>L</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'alpha' }} />
												<span>A</span>
											</div>
										</div>
									}

									@if (api.format.startsWith('rgb')) {
										<div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'red' }} />
												<span>R</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'green' }} />
												<span>G</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'blue' }} />
												<span>B</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'alpha' }} />
												<span>A</span>
											</div>
										</div>
									}

									@if (api.format.startsWith('hsb')) {
										<div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'hue' }} />
												<span>H</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'saturation' }} />
												<span>S</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'brightness' }} />
												<span>B</span>
											</div>
											<div>
												<ArkColorPicker.ChannelInput {...{ channel: 'alpha' }} />
												<span>A</span>
											</div>
										</div>
									}

									<hr />

									<ArkColorPicker.SwatchGroup>
										<p>Swatches</p>
										@for (let preset of presets) {
											<ArkColorPicker.SwatchTrigger {...{ value: preset }}>
												<div>
													<ArkColorPicker.TransparencyGrid {...{ size: '4px' }} />
													<ArkColorPicker.Swatch {...{ value: preset }} />
												</div>
											</ArkColorPicker.SwatchTrigger>
										}
									</ArkColorPicker.SwatchGroup>
								</div>
							</ArkColorPicker.Content>
						</ArkColorPicker.Positioner>
					</Portal>
				</>}
			/>
		</ArkColorPicker.Root>
	</>
}
