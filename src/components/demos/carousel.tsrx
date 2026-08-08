import { Carousel as ArkCarousel } from '@celados/ripple-ark/carousel';
import { LuChevronLeft, LuChevronRight } from '../../lib/lucide-icons.tsrx';

const items = [
	'https://tinyurl.com/dd44dvue',
	'https://tinyurl.com/2s3pzdvd',
	'https://tinyurl.com/bdffcbjr',
	'https://tinyurl.com/4hpw7nmf',
	'https://tinyurl.com/7ksvxfjh',
];
export function Carousel() @{
	<>
		<ArkCarousel.Root
			{...{
				id: 'carousel',
				slideCount: items.length,
			}}
		>
			<ArkCarousel.Context
				render={(api) => <>
					<ArkCarousel.ItemGroup>
						@for (const image of items; index index) {
							<ArkCarousel.Item {...{ index }}>
								<img src={image} alt={`Slide Image ${index}`} />
							</ArkCarousel.Item>
						}
					</ArkCarousel.ItemGroup>

					<ArkCarousel.Control>
						<ArkCarousel.PrevTrigger>
							<LuChevronLeft />
						</ArkCarousel.PrevTrigger>
						<ArkCarousel.IndicatorGroup>
							@for (const _ of api.pageSnapPoints; index index) {
								<ArkCarousel.Indicator {...{ index }} />
							}
						</ArkCarousel.IndicatorGroup>
						<ArkCarousel.NextTrigger>
							<LuChevronRight />
						</ArkCarousel.NextTrigger>
					</ArkCarousel.Control>
				</>}
			/>
		</ArkCarousel.Root>
	</>
}
