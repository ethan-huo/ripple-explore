import { Avatar as ArkAvatar } from '@celados/ripple-ark/avatar';

const name = 'John Doe';
const src = 'https://avatar.iran.liara.run/public/10';

export function Avatar() @{
	const initial = name.split(' ').map((s) => s[0]).join('');

	<>
		<ArkAvatar.Root
			{...{
				id: 'avatar',
			}}
		>
			<ArkAvatar.Fallback>
				<div>{initial}</div>
			</ArkAvatar.Fallback>
			<ArkAvatar.Image alt={name} referrerPolicy="no-referrer" src={src} />
		</ArkAvatar.Root>
	</>
}
