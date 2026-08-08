import { NumberInput as ArkNumberInput } from '@celados/ripple-ark/number-input';
import { LuChevronUp, LuChevronDown } from '../../lib/lucide-icons.tsrx';

export function NumberInput() @{
	<>
		<ArkNumberInput.Root
			{...{
				id: 'number-input',
			}}
		>
			<ArkNumberInput.Label>Enter number:</ArkNumberInput.Label>
			<div>
				<ArkNumberInput.Input />
				<div>
					<ArkNumberInput.IncrementTrigger>
						<LuChevronUp />
					</ArkNumberInput.IncrementTrigger>
					<ArkNumberInput.DecrementTrigger>
						<LuChevronDown />
					</ArkNumberInput.DecrementTrigger>
				</div>
			</div>
		</ArkNumberInput.Root>
	</>
}
