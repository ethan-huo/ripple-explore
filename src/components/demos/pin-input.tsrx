import { PinInput as ArkPinInput } from '@celados/ripple-ark/pin-input';

export function PinInput() @{
	<>
		<ArkPinInput.Root
			{...{
				id: 'pin-input',
				placeholder: '○',
				count: 4,
			}}
		>
			<ArkPinInput.Context
				render={(api) => <>
					<ArkPinInput.Label>Enter code:</ArkPinInput.Label>
					<ArkPinInput.Control>
						@for (const index of api.items) {
							<ArkPinInput.Input {...{ index }} />
						}
					</ArkPinInput.Control>
					<ArkPinInput.HiddenInput />
					<button onClick={() => api.clearValue()}>Clear</button>
				</>}
			/>
		</ArkPinInput.Root>
	</>
}
