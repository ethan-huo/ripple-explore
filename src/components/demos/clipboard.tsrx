import { Clipboard as ArkClipboard } from '@celados/ripple-ark/clipboard';
import { LuCheck, LuClipboardCopy } from '../../lib/lucide-icons.tsrx';

export function Clipboard() @{
	<>
		<ArkClipboard.Root
			{...{
				id: 'clipboard',
				value: 'https://www.tsrxjs.com/',
			}}
		>
			<ArkClipboard.Context
				render={(api) => <>
					<ArkClipboard.Label>Copy this link</ArkClipboard.Label>
					<ArkClipboard.Control>
						<ArkClipboard.Input />
						<ArkClipboard.Trigger>
							@if (api.copied) {
								<LuCheck />
							} @else {
								<LuClipboardCopy />
							}
						</ArkClipboard.Trigger>
					</ArkClipboard.Control>
				</>}
			/>
		</ArkClipboard.Root>
	</>
}
