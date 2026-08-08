import {
	CascadeSelect as ArkCascadeSelect,
	type Api as CascadeSelectApi,
} from '@celados/ripple-ark/cascade-select';
import { createCascadeSelectCollection } from '@celados/ripple-ark';
import { track, Portal } from 'ripple';
import { trackSplit } from '../../lib/track-split';
import { LuChevronDown, LuChevronRight, LuCheck, LuX } from '../../lib/lucide-icons.tsrx';

export function CascadeSelect() @{
	<>
		<ArkCascadeSelect.Root
			{...{
				id: 'cascade-select',
				collection,
			}}
		>
			<ArkCascadeSelect.Context
				render={(api) => <>
					<ArkCascadeSelect.Label>Location</ArkCascadeSelect.Label>
					<ArkCascadeSelect.Control>
						<ArkCascadeSelect.Trigger>
							<span>{api.valueAsString || 'Select location'}</span>
							<ArkCascadeSelect.Indicator>
								<LuChevronDown size={16} />
							</ArkCascadeSelect.Indicator>
						</ArkCascadeSelect.Trigger>
						<ArkCascadeSelect.ClearTrigger>
							<LuX size={14} />
						</ArkCascadeSelect.ClearTrigger>
					</ArkCascadeSelect.Control>
					<Portal target={document.body}>
						<ArkCascadeSelect.Positioner>
							<ArkCascadeSelect.Content>
								<TreeNode node={collection.rootNode} indexPath={[]} value={[]} {api} />
							</ArkCascadeSelect.Content>
						</ArkCascadeSelect.Positioner>
					</Portal>
				</>}
			/>
		</ArkCascadeSelect.Root>
	</>
}

type TreeNodeProps = {
	node: Node;
	indexPath?: number[];
	value?: string[];
	api: CascadeSelectApi;
};

function TreeNode(props: TreeNodeProps) @{
	let [indexPath, value, node, api] = trackSplit(props, ['indexPath', 'value', 'node', 'api']);
	let nodeProps = track(
		() => ({ indexPath: indexPath.value ?? [], value: value.value ?? [], item: node.value }),
	);
	let nodeState = track(() => api.value.getItemState(nodeProps.value));
	let children = track(() => collection.getNodeChildren(node.value) || []);

	let highlightedChild = track(() => nodeState.value.highlightedChild);
	let highlightedIndexPath = track(
		() => [
			...(indexPath.value ?? []),
			nodeState.value.highlightedIndex,
		],
	);
	let highlightedValue = track(
		() => nodeState.value.highlightedChild
			? [...(value.value ?? []), collection.getNodeValue(nodeState.value.highlightedChild)]
			: value.value ?? [],
	);

	<>
		<ArkCascadeSelect.List {...nodeProps.value}>
			@for (const item of children.value; index index) {
				let itemProps = track(
					() => ({
						indexPath: [...(indexPath.value ?? []), index],
						value: [...(value.value ?? []), collection.getNodeValue(item)],
						item,
					}),
				);

				let itemState = track(() => api.value.getItemState(itemProps.value));

				<ArkCascadeSelect.Item {...itemProps.value}>
					<ArkCascadeSelect.ItemText>{item.label}</ArkCascadeSelect.ItemText>
					@if (itemState.value.hasChildren) {
						<span data-scope="cascade-select" data-part="branch-indicator">
							<LuChevronRight size={14} />
						</span>
					}
					<ArkCascadeSelect.ItemIndicator>
						<LuCheck size={12} />
					</ArkCascadeSelect.ItemIndicator>
				</ArkCascadeSelect.Item>
			}
		</ArkCascadeSelect.List>
		@if (highlightedChild.value && collection.isBranchNode(highlightedChild.value)) {
			<TreeNode
				node={highlightedChild.value}
				indexPath={highlightedIndexPath.value}
				value={highlightedValue.value}
				api={api.value}
			/>
		}
	</>
}

type Node = {
	label: string;
	value: string;
	children?: Node[];
};

const collection = createCascadeSelectCollection<Node>({
	nodeToValue: (node) => node.value,
	nodeToString: (node) => node.label,
	nodeToChildren: (node) => node.children ?? [],
	rootNode: {
		label: 'ROOT',
		value: 'ROOT',
		children: [
			{
				label: 'North America',
				value: 'north-america',
				children: [
					{
						label: 'United States',
						value: 'us',
						children: [
							{ label: 'New York', value: 'ny' },
							{ label: 'California', value: 'ca' },
							{ label: 'Texas', value: 'tx' },
						],
					},
					{
						label: 'Canada',
						value: 'ca-country',
						children: [
							{ label: 'Ontario', value: 'on' },
							{ label: 'British Columbia', value: 'bc' },
						],
					},
				],
			},
			{
				label: 'Africa',
				value: 'africa',
				children: [
					{
						label: 'Nigeria',
						value: 'ng',
						children: [
							{ label: 'Lagos', value: 'lagos' },
							{ label: 'Abuja', value: 'abuja' },
						],
					},
					{
						label: 'Kenya',
						value: 'ke',
						children: [
							{ label: 'Nairobi', value: 'nairobi' },
							{ label: 'Mombasa', value: 'mombasa' },
						],
					},
				],
			},
			{
				label: 'Asia',
				value: 'asia',
				children: [
					{
						label: 'Japan',
						value: 'jp',
						children: [
							{ label: 'Tokyo', value: 'tokyo' },
							{ label: 'Osaka', value: 'osaka' },
						],
					},
					{
						label: 'India',
						value: 'in',
						children: [
							{ label: 'Mumbai', value: 'mumbai' },
							{ label: 'Delhi', value: 'delhi' },
						],
					},
				],
			},
		],
	},
});
