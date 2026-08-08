import { TagsInput as ArkTagsInput } from '@celados/ripple-ark/tags-input';
import { LuX } from '../../lib/lucide-icons.tsrx';

export function TagsInput() @{
	<>
		<ArkTagsInput.Root
			{...{
				id: 'tags-input',
				defaultValue: ['Ripple JS', 'Svelte'],
			}}
		>
			<ArkTagsInput.Context
				render={(api) => <>
					<ArkTagsInput.Label>Enter frameworks:</ArkTagsInput.Label>
					<ArkTagsInput.Control>
						@for (const value of api.value; index index) {
							<ArkTagsInput.Item {...{ index, value }}>
								<ArkTagsInput.ItemPreview {...{ index, value }}>
									<span>{value}</span>
									<ArkTagsInput.ItemDeleteTrigger {...{ index, value }}>
										<LuX />
									</ArkTagsInput.ItemDeleteTrigger>
								</ArkTagsInput.ItemPreview>
								<ArkTagsInput.ItemInput {...{ index, value }} />
							</ArkTagsInput.Item>
						}
						<ArkTagsInput.Input placeholder="Add tag..." />
					</ArkTagsInput.Control>
				</>}
			/>
		</ArkTagsInput.Root>
	</>
}
