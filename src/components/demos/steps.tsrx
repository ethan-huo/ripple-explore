import { Steps as ArkSteps } from '@celados/ripple-ark/steps';

export function Steps() @{
	<>
		<ArkSteps.Root
			{...{
				id: 'steps',
				count: stepsData.length,
				orientation: 'horizontal',
			}}
		>
			<ArkSteps.List>
				<ArkSteps.Item {...{ index: 0 }}>
					<ArkSteps.Trigger {...{ index: 0 }}>
						<ArkSteps.Indicator {...{ index: 0 }}>1</ArkSteps.Indicator>
						<span>{stepsData[0].title}</span>
					</ArkSteps.Trigger>
					<ArkSteps.Separator {...{ index: 0 }} />
				</ArkSteps.Item>
				<ArkSteps.Item {...{ index: 1 }}>
					<ArkSteps.Trigger {...{ index: 1 }}>
						<ArkSteps.Indicator {...{ index: 1 }}>2</ArkSteps.Indicator>
						<span>{stepsData[1].title}</span>
					</ArkSteps.Trigger>
					<ArkSteps.Separator {...{ index: 1 }} />
				</ArkSteps.Item>
				<ArkSteps.Item {...{ index: 2 }}>
					<ArkSteps.Trigger {...{ index: 2 }}>
						<ArkSteps.Indicator {...{ index: 2 }}>3</ArkSteps.Indicator>
						<span>{stepsData[2].title}</span>
					</ArkSteps.Trigger>
					<ArkSteps.Separator {...{ index: 2 }} />
				</ArkSteps.Item>
				<ArkSteps.Item {...{ index: 3 }}>
					<ArkSteps.Trigger {...{ index: 3 }}>
						<ArkSteps.Indicator {...{ index: 3 }}>4</ArkSteps.Indicator>
						<span>{stepsData[3].title}</span>
					</ArkSteps.Trigger>
					<ArkSteps.Separator {...{ index: 3 }} />
				</ArkSteps.Item>
			</ArkSteps.List>

			<ArkSteps.Content {...{ index: 0 }}>{stepsData[0].title}</ArkSteps.Content>
			<ArkSteps.Content {...{ index: 1 }}>{stepsData[1].title}</ArkSteps.Content>
			<ArkSteps.Content {...{ index: 2 }}>{stepsData[2].title}</ArkSteps.Content>
			<ArkSteps.Content {...{ index: 3 }}>{stepsData[3].title}</ArkSteps.Content>

			<ArkSteps.Content {...{ index: stepsData.length }}>
				Complete - Thank you 🎉
			</ArkSteps.Content>

			<div>
				<ArkSteps.PrevTrigger>Back</ArkSteps.PrevTrigger>
				<ArkSteps.NextTrigger>Next</ArkSteps.NextTrigger>
			</div>
		</ArkSteps.Root>
	</>
}

const stepsData = [
	{ title: 'Account' },
	{ title: 'Profile' },
	{ title: 'Preferences' },
	{ title: 'Review' },
];
