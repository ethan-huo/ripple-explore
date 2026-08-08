import { Accordion as ArkAccordion } from '@celados/ripple-ark/accordion';
import { track } from 'ripple';

const data = [
	{ id: 'home', label: 'Home' },
	{ id: 'about', label: 'About' },
	{ id: 'contact', label: 'Contact' },
];

export function Accordion() @{
	const disabled = track(false);

	<>
		<button
			data-testid="toggle-accordion-disabled"
			onClick={() => (disabled.value = !disabled.value)}
		>
			{disabled.value ? 'Enable accordion' : 'Disable accordion'}
		</button>
		<ArkAccordion.Root
			{...{
				id: 'accordion-1',
				defaultValue: ['contact'],
				disabled: disabled.value,
			}}
		>
			@for (const item of data) {
				<ArkAccordion.Item {...{ value: item.id }}>
					<h3>
						<ArkAccordion.ItemTrigger {...{ value: item.id }}>
							{item.label}
							<ArkAccordion.ItemIndicator {...{ value: item.id }} />
						</ArkAccordion.ItemTrigger>
					</h3>
					<ArkAccordion.ItemContent {...{ value: item.id }}>
						This is the content for{' '}
						{item.label}
					</ArkAccordion.ItemContent>
				</ArkAccordion.Item>
			}
		</ArkAccordion.Root>
	</>
}
