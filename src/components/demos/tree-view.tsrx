import { TreeView as ArkTreeView } from '@celados/ripple-ark/tree-view';
import { createTreeCollection } from '@celados/ripple-ark';
import { LuFile, LuFolder, LuChevronRight } from '../../lib/lucide-icons.tsrx';

export function TreeView() @{
	<>
		<ArkTreeView.Root
			{...{
				id: 'tree-view',
				collection,
			}}
		>
			<ArkTreeView.Context
				render={(api) => <>
					<ArkTreeView.Label>My Documents</ArkTreeView.Label>
					<div data-scope="tree-view" data-part="controls">
						<button data-scope="tree-view" data-part="trigger" onClick={() => api.collapse()}>
							Collapse All
						</button>
						<button data-scope="tree-view" data-part="trigger" onClick={() => api.expand()}>
							Expand All
						</button>
					</div>
					<ArkTreeView.Tree>
						@if (collection.rootNode.children) {
							@for (const node of collection.rootNode.children; index nodeIndex) {
								<TreeNode node={node} indexPath={[nodeIndex]} />
							}
						}
					</ArkTreeView.Tree>
				</>}
			/>
		</ArkTreeView.Root>
	</>
}

type Node = {
	id: string;
	name: string;
	children?: Node[];
};

const collection = createTreeCollection<Node>({
	nodeToValue: (node) => node.id,
	nodeToString: (node) => node.name,
	rootNode: {
		id: 'ROOT',
		name: '',
		children: [
			{
				id: 'node_modules',
				name: 'node_modules',
				children: [
					{ id: 'node_modules/zag-js', name: 'zag-js' },
					{ id: 'node_modules/@celados/ripple-ark', name: '@celados/ripple-ark' },
					{ id: 'node_modules/ripple', name: 'ripple' },
					{
						id: 'src/lib/lucide-icons.tsrx',
						name: 'lucide-icons.tsrx',
						children: [
							{ id: 'src/lib/lucide-icons.tsrx#icon', name: 'Icon' },
							{ id: 'src/lib/lucide-icons.tsrx#exports', name: 'exports' },
						],
					},
				],
			},
			{
				id: 'src',
				name: 'src',
				children: [
					{ id: 'src/App.tsrx', name: 'App.tsrx' },
					{ id: 'src/Layout.tsrx', name: 'Layout.tsrx' },
					{
						id: 'src/components',
						name: 'components',
						children: [
							{ id: 'src/components/Button.tsrx', name: 'Button.tsrx' },
							{ id: 'src/components/Card.tsrx', name: 'Card.tsrx' },
						],
					},
					{ id: 'src/index.ts', name: 'index.ts' },
				],
			},
			{ id: 'vite.config.js', name: 'vite.config.js' },
			{ id: 'package.json', name: 'package.json' },
			{ id: 'tsconfig.json', name: 'tsconfig.json' },
			{ id: 'README.md', name: 'README.md' },
		],
	},
});

function TreeNode(props: { indexPath: number[]; node: Node }) @{
	const { indexPath, node } = props;

	<ArkTreeView.NodeProvider {indexPath} {node}>
		<ArkTreeView.NodeContext
			render={(state) => <>
				@if (state.isBranch) {
					<ArkTreeView.Branch>
						<ArkTreeView.BranchControl>
							<LuFolder size={16} />
							<ArkTreeView.BranchText>{node.name}</ArkTreeView.BranchText>
							<ArkTreeView.BranchIndicator>
								<LuChevronRight size={16} />
							</ArkTreeView.BranchIndicator>
						</ArkTreeView.BranchControl>
						<ArkTreeView.BranchContent>
							<ArkTreeView.BranchIndentGuide />
							@if (node.children) {
								@for (const childNode of node.children; index childIndex) {
									<TreeNode node={childNode} indexPath={[...indexPath, childIndex]} />
								}
							}
						</ArkTreeView.BranchContent>
					</ArkTreeView.Branch>
				} @else {
					<ArkTreeView.Item>
						<LuFile size={16} />
						<ArkTreeView.ItemText>{node.name}</ArkTreeView.ItemText>
					</ArkTreeView.Item>
				}
			</>}
		/>
	</ArkTreeView.NodeProvider>
}
