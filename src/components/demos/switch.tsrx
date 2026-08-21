import { Switch as ArkSwitch } from '@celados/ripple-ark/switch';

function Row(props: {
	id: string;
	label: string;
	disabled?: boolean;
	class?: string;
	'data-size'?: 'sm' | 'lg';
}) @{
	const { id, label, disabled, class: className, 'data-size': size } = props;
	<ArkSwitch.Root id={id} disabled={disabled} class={className} data-size={size}>
		<ArkSwitch.Context
			render={(api) => <>
				<ArkSwitch.HiddenInput />
				<ArkSwitch.Control>
					<ArkSwitch.Thumb />
				</ArkSwitch.Control>
				<ArkSwitch.Label>
					{api.checked ? `${label} · on` : `${label} · off`}
				</ArkSwitch.Label>
			</>}
		/>
	</ArkSwitch.Root>
}

export function Switch() @{
	// 旧 catalog 是 w-11/h-6/thumb-5。var 覆盖几何，不写 w/h utility。
	const catalog =
		'[--glaze-switch-w:2.75rem] [--glaze-switch-h:1.5rem] [--glaze-switch-thumb:1.25rem] [--glaze-switch-pad:0.125rem]';
	<div class="flex flex-col items-start gap-4">
		<Row id="switch" label="catalog size" class={catalog} />
		<Row id="switch-default" label="glaze default" />
		<Row id="switch-lg" label="data-size lg" data-size="lg" />
		<Row id="switch-off" label="disabled" disabled={true} class={catalog} />
	</div>
}
