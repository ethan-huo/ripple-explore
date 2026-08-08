import { ImageCropper as ArkImageCropper } from '@celados/ripple-ark/image-cropper';
import { imageCropperHandles } from '@celados/ripple-ark';
import { track } from 'ripple';

export function ImageCropper() @{
	let previewUrl = track('');

	async function updatePreview() {
		// const dataUrl = await api.value.getCroppedImage({
		//     output: "dataUrl",
		//     type: "image/png",
		// });

		// if (dataUrl) {
		//     previewUrl.value = dataUrl;
		// }
	}

	function resetCrop() {
		previewUrl.value = '';
	}

	<>
		@if (!previewUrl.value) {
			<ArkImageCropper.Root
				{...{
					id: 'image-cropper',
					initialCrop: { x: 140, y: 170, width: 200, height: 150 },
				}}
			>
				<ArkImageCropper.Context
					render={(api) => <>
						<ArkImageCropper.Viewport>
							<ArkImageCropper.Image
								src="https://picsum.photos/seed/crop/640/400"
								crossOrigin="anonymous"
							/>

							<ArkImageCropper.Selection>
								@for (const position of imageCropperHandles; key position) {
									<ArkImageCropper.Handle {...{ position }}>
										<span />
									</ArkImageCropper.Handle>
								}
							</ArkImageCropper.Selection>
						</ArkImageCropper.Viewport>
					</>}
				/>
			</ArkImageCropper.Root>
		}

		<div data-scope="image-cropper" data-part="br" />

		<div data-scope="image-cropper" data-part="preview">
			@if (previewUrl.value) {
				<div data-scope="image-cropper" data-part="preview-container">
					<img
						src={previewUrl.value}
						alt="Cropped preview"
						data-scope="image-cropper"
						data-part="preview-image"
					/>
				</div>
			}

			<div data-scope="image-cropper" data-part="controls">
				<button
					onClick={previewUrl.value ? resetCrop : updatePreview}
					data-scope="image-cropper"
					data-part="preview-button"
				>
					{previewUrl.value ? 'Reset Crop' : 'Crop Image'}
				</button>
			</div>
		</div>
	</>
}
