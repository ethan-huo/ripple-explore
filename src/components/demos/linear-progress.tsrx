import { Progress as ArkProgress } from '@celados/ripple-ark/progress';

export function LinearProgress() @{
	<>
		<div>
			<ArkProgress.Root
				{...{
					id: 'linear-progress',
					defaultValue: 60,
				}}
			>
				<ArkProgress.Context
					render={(api) => <>
						<ArkProgress.Label>Upload progress</ArkProgress.Label>
						<ArkProgress.Track>
							<ArkProgress.Range />
						</ArkProgress.Track>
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
