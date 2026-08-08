import { PasswordInput as ArkPasswordInput } from '@celados/ripple-ark/password-input';
import { LuEye, LuEyeOff } from '../../lib/lucide-icons.tsrx';

export function PasswordInput() @{
	<>
		<ArkPasswordInput.Root
			{...{
				id: 'password-input',
			}}
		>
			<ArkPasswordInput.Context
				render={(api) => <>
					<ArkPasswordInput.Label>Password</ArkPasswordInput.Label>
					<ArkPasswordInput.Control>
						<ArkPasswordInput.Input />
						<ArkPasswordInput.VisibilityTrigger>
							<ArkPasswordInput.Indicator>
								@if (api.visible) {
									<LuEye />
								} @else {
									<LuEyeOff />
								}
							</ArkPasswordInput.Indicator>
						</ArkPasswordInput.VisibilityTrigger>
					</ArkPasswordInput.Control>
				</>}
			/>
		</ArkPasswordInput.Root>
	</>
}
