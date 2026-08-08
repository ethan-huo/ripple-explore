import { Splitter as ArkSplitter } from '@celados/ripple-ark/splitter';

export function Splitter() @{
	<>
		<ArkSplitter.Root
			{...{
				id: 'splitter',
				panels: [{ id: 'a' }, { id: 'b' }],
				defaultSize: [50, 50],
			}}
		>
			<ArkSplitter.Panel {...{ id: 'a' }}>
				<p>A</p>
			</ArkSplitter.Panel>
			<ArkSplitter.ResizeTrigger {...{ id: 'a:b' }} />
			<ArkSplitter.Panel {...{ id: 'b' }}>
				<p>B</p>
			</ArkSplitter.Panel>
		</ArkSplitter.Root>
	</>
}
