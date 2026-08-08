import { Listbox as ArkListbox } from '@celados/ripple-ark/listbox';
import { createListboxCollection } from '@celados/ripple-ark';

export function Listbox() @{
	const collection = createListboxCollection({
		items: people,
		itemToValue: (item) => item.id.toString(),
		itemToString: (item) => item.name,
		groupBy: (item) => (item.favorite ? 'Favorites' : 'Others'),
		groupSort: ['Favorites', 'Others'],
	});

	const groups = collection.group();

	<>
		<ArkListbox.Root
			{...{
				id: 'listbox',
				collection,
			}}
		>
			<ArkListbox.Content>
				@for (const [group, items] of groups) {
					<ArkListbox.ItemGroup {...{ id: group }}>
						<ArkListbox.ItemGroupLabel {...{ htmlFor: group }}>{group}</ArkListbox.ItemGroupLabel>
						@for (const item of items) {
							<ArkListbox.Item {...{ item }}>
								<img src={item.image_url} alt={item.name} />
								{item.name}
							</ArkListbox.Item>
						}
					</ArkListbox.ItemGroup>
				}
			</ArkListbox.Content>
		</ArkListbox.Root>
	</>
}

interface Item {
	id: number;
	image_url: string;
	name: string;
	username: string;
	favorite?: boolean;
}

const people: Item[] = [
	{
		id: 1,
		image_url: 'https://avatar.iran.liara.run/public/10',
		name: 'Maya Patel',
		username: '@maya_p',
		favorite: true,
	},
	{
		id: 2,
		image_url: 'https://avatar.iran.liara.run/public/11',
		name: 'Alex Rodriguez',
		username: '@alex_r',
		favorite: true,
	},
	{
		id: 3,
		image_url: 'https://avatar.iran.liara.run/public/12',
		name: 'Jamie Chen',
		username: '@jamie_c',
		favorite: true,
	},
	{
		id: 4,
		image_url: 'https://avatar.iran.liara.run/public/13',
		name: 'Taylor Swift',
		username: '@taylor_s',
	},
	{
		id: 5,
		image_url: 'https://avatar.iran.liara.run/public/14',
		name: 'Jordan Lee',
		username: '@jordan_l',
	},
	{
		id: 6,
		image_url: 'https://avatar.iran.liara.run/public/15',
		name: 'Morgan Davis',
		username: '@morgan_d',
	},
	{
		id: 7,
		image_url: 'https://avatar.iran.liara.run/public/16',
		name: 'Casey Wilson',
		username: '@casey_w',
	},
];
