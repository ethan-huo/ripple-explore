import { Editable as ArkEditable } from '@celados/ripple-ark/editable';

export function Editable() @{
	<>
		<ArkEditable.Root
			{...{
				id: 'editable',
				placeholder: 'Enter your text...',
				submitMode: 'enter',
			}}
		>
			<ArkEditable.Context
				render={(api) => <>
					<ArkEditable.Area>
						<ArkEditable.Input />
						<ArkEditable.Preview>{api.valueText}</ArkEditable.Preview>
					</ArkEditable.Area>

					<ArkEditable.Control>
						@if (api.editing) {
							<>
								<ArkEditable.SubmitTrigger>Save</ArkEditable.SubmitTrigger>
								<ArkEditable.CancelTrigger>Cancel</ArkEditable.CancelTrigger>
							</>
						} @else {
							<ArkEditable.EditTrigger>Edit</ArkEditable.EditTrigger>
						}
					</ArkEditable.Control>
				</>}
			/>
		</ArkEditable.Root>
	</>
}
