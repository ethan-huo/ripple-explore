import { Presence as ArkPresence } from '@celados/ripple-ark/presence';
import { track } from 'ripple';

export function Presence() @{
	let present = track(false);

	<div data-scope="presence" data-part="root">
		<button onClick={() => (present.value = !present.value)}>Toggle</button>
		<ArkPresence.Root present={present} data-scope="presence" data-part="content">
			Content
		</ArkPresence.Root>
	</div>
}
