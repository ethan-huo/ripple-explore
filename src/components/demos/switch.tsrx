import { Switch as ArkSwitch } from '@celados/ripple-ark/switch';

export function Switch() @{
	<>
		<ArkSwitch.Root
			{...{
				id: 'switch',
			}}
		>
			<ArkSwitch.Context
				render={(api) => <>
					<ArkSwitch.HiddenInput />
					<ArkSwitch.Control>
						<ArkSwitch.Thumb />
					</ArkSwitch.Control>
					<ArkSwitch.Label>
						{api.checked ? 'On' : 'Off'}
					</ArkSwitch.Label>
				</>}
			/>
		</ArkSwitch.Root>
	</>
}
