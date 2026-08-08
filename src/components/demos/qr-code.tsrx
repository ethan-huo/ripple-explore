import { QrCode as ArkQrCode } from '@celados/ripple-ark/qr-code';

export function QrCode() @{
	<>
		<ArkQrCode.Root
			{...{
				id: 'qr-code',
				value: 'https://www.tsrxjs.com',
				encoding: { ecc: 'H' },
			}}
		>
			<ArkQrCode.Frame>
				<ArkQrCode.Pattern />
			</ArkQrCode.Frame>
			<ArkQrCode.Overlay>
				<img src="https://www.tsrxjs.com/favicon.svg" alt="" />
			</ArkQrCode.Overlay>
		</ArkQrCode.Root>
	</>
}
