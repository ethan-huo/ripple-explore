import { ToggleGroup as ArkToggleGroup } from '@celados/ripple-ark/toggle-group';
import { LuBold, LuItalic, LuUnderline } from '../../lib/lucide-icons.tsrx';

export function ToggleGroup() @{
	<>
		<ArkToggleGroup.Root
			{...{
				id: 'toggle-group',
				defaultValue: ['bold'],
				multiple: true,
			}}
		>
			<ArkToggleGroup.Item {...{ value: 'bold' }}>
				<LuBold size={16} />
			</ArkToggleGroup.Item>
			<ArkToggleGroup.Item {...{ value: 'italic' }}>
				<LuItalic size={16} />
			</ArkToggleGroup.Item>
			<ArkToggleGroup.Item {...{ value: 'underline' }}>
				<LuUnderline size={16} />
			</ArkToggleGroup.Item>
		</ArkToggleGroup.Root>
	</>
}
