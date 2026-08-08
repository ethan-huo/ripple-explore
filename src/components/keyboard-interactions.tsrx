import { Card } from './/ui/card.tsrx';
import { getAccessibilityDoc } from '@zag-js/docs';
import { LuKeyboard } from '../lib/lucide-icons.tsrx';
import { Kbd } from './ui/kbd.tsrx';
import { track } from 'ripple';

function getKeyboardInteractions(id: string) {
	try {
		return getAccessibilityDoc(id).keyboard ?? [];
	} catch {
		// Zag intentionally has no accessibility document for some machines.
		return [];
	}
}

export function KeyboardInteractions(props: any) @{
	let &{ id } = props;
	const keyboard = track(() => getKeyboardInteractions(id));

	<>
		@if (keyboard.value.length > 0) {
			<Card class="p-5">
				<div class="flex items-center gap-2 mb-4">
					<LuKeyboard class="h-4 w-4 text-primary" />
					<h3 class="text-base font-semibold">Keyboard Interactions</h3>
				</div>
				<div class="overflow-x-auto">
					<table class="w-full text-sm">
						<thead>
							<tr class="border-b border-border">
								<th class="text-left py-2 font-semibold">Key</th>
								<th class="text-left py-2 font-semibold">
									Description
								</th>
							</tr>
						</thead>
						<tbody>
							@for (const item of keyboard.value) {
								<tr class="not-last:border-b border-border">
									<td class="py-2 flex gap-2 items-center">
										@for (const key of item.keys) {
											<Kbd>{key}</Kbd>
										}
									</td>
									<td class="py-2">
										<span innerHTML={item.description} />
									</td>
								</tr>
							}
						</tbody>
					</table>
				</div>
			</Card>
		}
	</>
}
