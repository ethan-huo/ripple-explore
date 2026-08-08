import { FileUpload as ArkFileUpload } from '@celados/ripple-ark/file-upload';
import { LuX } from '../../lib/lucide-icons.tsrx';

export function FileUpload() @{
	<>
		<ArkFileUpload.Root
			{...{
				id: 'file-upload',
				accept: 'image/*',
			}}
		>
			<ArkFileUpload.Context
				render={(api) => <>
					<ArkFileUpload.Dropzone>
						<ArkFileUpload.HiddenInput />
						<span>Drag your files here</span>
						<ArkFileUpload.Trigger>Open File Upload</ArkFileUpload.Trigger>
					</ArkFileUpload.Dropzone>

					<div>
						@for (const file of api.acceptedFiles) {
							<ArkFileUpload.Item {...{ file }}>
								<ArkFileUpload.ItemName {...{ file }}>{file.name}</ArkFileUpload.ItemName>
								<ArkFileUpload.ItemSizeText {...{ file }}>{api.getFileSize(
									file,
								)}</ArkFileUpload.ItemSizeText>
								<ArkFileUpload.ItemDeleteTrigger {...{ file }}>
									<LuX />
								</ArkFileUpload.ItemDeleteTrigger>
							</ArkFileUpload.Item>
						}
					</div>
				</>}
			/>
		</ArkFileUpload.Root>
	</>
}
