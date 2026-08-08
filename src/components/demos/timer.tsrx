import { Timer as ArkTimer } from '@celados/ripple-ark/timer';
import { parseTimerDuration } from '@celados/ripple-ark';

export function Timer() @{
	<>
		<ArkTimer.Root
			{...{
				id: 'timer',
				countdown: true,
				autoStart: true,
				startMs: parseTimerDuration({ days: 2, seconds: 10 }),
				interval: 1000,
			}}
		>
			<ArkTimer.Context
				render={(api) => <>
					<ArkTimer.Area>
						<ArkTimer.Item {...{ type: 'days' }}>{api.formattedTime.days}</ArkTimer.Item>
						<ArkTimer.Separator>:</ArkTimer.Separator>
						<ArkTimer.Item {...{ type: 'hours' }}>{api.formattedTime.hours}</ArkTimer.Item>
						<ArkTimer.Separator>:</ArkTimer.Separator>
						<ArkTimer.Item {...{ type: 'minutes' }}>{api.formattedTime.minutes}</ArkTimer.Item>
						<ArkTimer.Separator>:</ArkTimer.Separator>
						<ArkTimer.Item {...{ type: 'seconds' }}>{api.formattedTime.seconds}</ArkTimer.Item>
					</ArkTimer.Area>

					<ArkTimer.Control>
						<ArkTimer.ActionTrigger {...{ action: 'pause' }}>
							Pause
						</ArkTimer.ActionTrigger>
						<ArkTimer.ActionTrigger {...{ action: 'resume' }}>
							Resume
						</ArkTimer.ActionTrigger>
					</ArkTimer.Control>
				</>}
			/>
		</ArkTimer.Root>
	</>
}
