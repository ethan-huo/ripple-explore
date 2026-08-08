import { SignaturePad as ArkSignaturePad } from '@celados/ripple-ark/signature-pad';
import { LuRotateCcw } from '../../lib/lucide-icons.tsrx';

export function SignaturePad() @{
	<>
		<ArkSignaturePad.Root
			{...{
				id: 'signature-pad',
			}}
		>
			<ArkSignaturePad.Label>Sign here</ArkSignaturePad.Label>
			<ArkSignaturePad.Control>
				<ArkSignaturePad.Segment />
				<ArkSignaturePad.ClearTrigger>
					<LuRotateCcw />
				</ArkSignaturePad.ClearTrigger>
				<ArkSignaturePad.Guide />
			</ArkSignaturePad.Control>
		</ArkSignaturePad.Root>
	</>
}
