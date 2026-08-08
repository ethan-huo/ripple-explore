import { Progress as ArkProgress } from '@celados/ripple-ark/progress';

export function CircularProgress() @{
	<>
		<div>
			<ArkProgress.Root
				{...{
					id: 'circular-progress',
					defaultValue: 60,
				}}
			>
				<ArkProgress.Context
					render={(api) => <>
						<ArkProgress.Label>Upload progress</ArkProgress.Label>
						<ArkProgress.Circle>
							<ArkProgress.CircleTrack />
							<ArkProgress.CircleRange />
						</ArkProgress.Circle>
						<ArkProgress.ValueText>{api.valueAsString}</ArkProgress.ValueText>
						<div>
							<button onClick={() => api.setValue((api.value ?? 0) - 20)}>Decrease</button>
							<button onClick={() => api.setValue((api.value ?? 0) + 20)}>Increase</button>
							<button onClick={() => api.setValue(null)}>Indeterminate</button>
						</div>
					</>}
				/>
			</ArkProgress.Root>
		</div>
	</>
}
