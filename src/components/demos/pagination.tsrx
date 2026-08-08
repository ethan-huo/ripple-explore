import { Pagination as ArkPagination } from '@celados/ripple-ark/pagination';
import { LuChevronLeft, LuChevronRight } from '../../lib/lucide-icons.tsrx';

export function Pagination() @{
	<ArkPagination.Root id="pagination" count={1000}>
		<ArkPagination.Context
			render={(api) => <>
				@if (api.totalPages > 1) {
					<ul role="pagination">
						<li>
							<ArkPagination.PrevTrigger href="#previous">
								<LuChevronLeft />

								<span>Previous Page</span>
							</ArkPagination.PrevTrigger>
						</li>
						@for (const page of api.pages; index index) {
							@if (page.type === 'page') {
								<li>
									<ArkPagination.Item
										href={`#${page.value}`}
										{...page}
									>{page.value}</ArkPagination.Item>
								</li>
							} @else {
								<li>
									<ArkPagination.Ellipsis {...{ index }}>
										...
									</ArkPagination.Ellipsis>
								</li>
							}
						}
						<li>
							<ArkPagination.NextTrigger href="#next">
								<LuChevronRight />

								<span>Next Page</span>
							</ArkPagination.NextTrigger>
						</li>
					</ul>
				}
			</>}
		/>
	</ArkPagination.Root>
}
