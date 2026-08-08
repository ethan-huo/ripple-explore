import { RadioGroup as ArkRadioGroup } from '@celados/ripple-ark/radio-group';

export function RadioGroup() @{
	<>
		<ArkRadioGroup.Root
			{...{
				id: 'radio-group',
				defaultValue: 'apple',
			}}
		>
			<ArkRadioGroup.Context
				render={(api) => <>
					<ArkRadioGroup.Label>Fruits</ArkRadioGroup.Label>
					<div>
						@for (const opt of items) {
							<ArkRadioGroup.Item {...{ value: opt.id }}>
								<ArkRadioGroup.ItemText {...{ value: opt.id }}>{opt.label}</ArkRadioGroup.ItemText>
								<ArkRadioGroup.ItemHiddenInput data-peer="" {...{ value: opt.id }} />
								<ArkRadioGroup.ItemControl {...{ value: opt.id }}>
									@if (api.value === opt.id) {
										<svg viewBox="0 0 24 24" fill="currentcolor" transform="scale(0.7)">
											<path
												d="M20.285 2l-11.285 11.567-5.286-5.011-3.714 3.716 9 8.728 15-15.285z"
											/>
										</svg>
									}
								</ArkRadioGroup.ItemControl>
							</ArkRadioGroup.Item>
						}
					</div>
				</>}
			/>
		</ArkRadioGroup.Root>
	</>
}

const items = [
	{ id: 'apple', label: 'Apple' },
	{ id: 'orange', label: 'Orange' },
	{ id: 'banana', label: 'Banana' },
	{ id: 'grape', label: 'Grape' },
];
