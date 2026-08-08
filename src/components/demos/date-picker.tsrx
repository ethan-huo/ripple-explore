import { DatePicker as ArkDatePicker } from '@celados/ripple-ark/date-picker';
import { Portal } from 'ripple';
import { LuCalendarDays, LuChevronLeft, LuChevronRight } from '../../lib/lucide-icons.tsrx';

export function DatePicker() @{
	<ArkDatePicker.Root
		{...{
			id: 'date-picker',
			locale: 'en-US',
			selectionMode: 'single',
		}}
	>
		<ArkDatePicker.Context
			render={(api) => <>
				<ArkDatePicker.Control>
					<ArkDatePicker.Input />
					<ArkDatePicker.Trigger>
						<LuCalendarDays />
					</ArkDatePicker.Trigger>
				</ArkDatePicker.Control>
				<Portal target={document.body}>
					<ArkDatePicker.Positioner>
						<ArkDatePicker.Content>
							<div hidden={api.view !== 'day'}>
								<ArkDatePicker.ViewControl {...{ view: 'year' }}>
									<ArkDatePicker.PrevTrigger>
										<LuChevronLeft />
									</ArkDatePicker.PrevTrigger>
									<ArkDatePicker.ViewTrigger>{api.visibleRangeText.start}</ArkDatePicker.ViewTrigger>
									<ArkDatePicker.NextTrigger>
										<LuChevronRight />
									</ArkDatePicker.NextTrigger>
								</ArkDatePicker.ViewControl>

								<ArkDatePicker.Table {...{ view: 'day' }}>
									<ArkDatePicker.TableHeader {...{ view: 'day' }}>
										<ArkDatePicker.TableRow {...{ view: 'day' }}>
											@for (let day of api.weekDays) {
												<th scope="col" aria-label={day.long}>{day.narrow}</th>
											}
										</ArkDatePicker.TableRow>
									</ArkDatePicker.TableHeader>
									<ArkDatePicker.TableBody {...{ view: 'day' }}>
										@for (let week of api.weeks) {
											<ArkDatePicker.TableRow {...{ view: 'day' }}>
												@for (let value of week) {
													<ArkDatePicker.TableCell {...{ value }}>
														<ArkDatePicker.TableCellTrigger
															{...{ value }}
														>{value.day}</ArkDatePicker.TableCellTrigger>
													</ArkDatePicker.TableCell>
												}
											</ArkDatePicker.TableRow>
										}
									</ArkDatePicker.TableBody>
								</ArkDatePicker.Table>
							</div>

							<div style={{ display: 'flex', gap: '40px' }}>
								<div hidden={api.view !== 'month'} style={{ width: '100%' }}>
									<ArkDatePicker.ViewControl {...{ view: 'month' }}>
										<ArkDatePicker.PrevTrigger {...{ view: 'month' }}>
											<LuChevronLeft />
										</ArkDatePicker.PrevTrigger>
										<ArkDatePicker.ViewTrigger
											{...{ view: 'month' }}
										>{api.visibleRange.start.year}</ArkDatePicker.ViewTrigger>
										<ArkDatePicker.NextTrigger {...{ view: 'month' }}>
											<LuChevronRight />
										</ArkDatePicker.NextTrigger>
									</ArkDatePicker.ViewControl>

									<ArkDatePicker.Table {...{ view: 'month', columns: 4 }}>
										<ArkDatePicker.TableBody {...{ view: 'month' }}>
											@for (let months of api.getMonthsGrid({ columns: 4, format: 'short' })) {
												<ArkDatePicker.TableRow>
													@for (let month of months) {
														<ArkDatePicker.TableCell {...{ ...month, columns: 4 }}>
															<ArkDatePicker.TableCellTrigger
																{...{ ...month, columns: 4 }}
															>{month.label}</ArkDatePicker.TableCellTrigger>
														</ArkDatePicker.TableCell>
													}
												</ArkDatePicker.TableRow>
											}
										</ArkDatePicker.TableBody>
									</ArkDatePicker.Table>
								</div>

								<div hidden={api.view !== 'year'} style={{ width: '100%' }}>
									<ArkDatePicker.ViewControl {...{ view: 'year' }}>
										<ArkDatePicker.PrevTrigger {...{ view: 'year' }}>
											<LuChevronLeft />
										</ArkDatePicker.PrevTrigger>
										<span>
											{api.getDecade().start}
											-
											{api.getDecade().end}
										</span>
										<ArkDatePicker.NextTrigger {...{ view: 'year' }}>
											<LuChevronRight />
										</ArkDatePicker.NextTrigger>
									</ArkDatePicker.ViewControl>

									<ArkDatePicker.Table {...{ view: 'year', columns: 4 }}>
										<ArkDatePicker.TableBody>
											@for (let years of api.getYearsGrid({ columns: 4 })) {
												<ArkDatePicker.TableRow {...{ view: 'year' }}>
													@for (let year of years) {
														<ArkDatePicker.TableCell {...{ ...year, columns: 4 }}>
															<ArkDatePicker.TableCellTrigger
																{...{ ...year, columns: 4 }}
															>{year.label}</ArkDatePicker.TableCellTrigger>
														</ArkDatePicker.TableCell>
													}
												</ArkDatePicker.TableRow>
											}
										</ArkDatePicker.TableBody>
									</ArkDatePicker.Table>
								</div>
							</div>
						</ArkDatePicker.Content>
					</ArkDatePicker.Positioner>
				</Portal>
			</>}
		/>
	</ArkDatePicker.Root>
}
